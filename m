Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391846;
	b=ubtGaimChJAtEN879S+tr7LSaR24xet92lMrJDv/LmWRZo+N1rVS4+10NDCTdnrgWSfv
	 OvdtRdih6v3dgbVeorZa98XUN9bZ6UwwbvsF6ozIimOcPxY4nmr8MCIOqZIxbWcgqRYG4
	 YWsn5G1twuqMkBjCkFua97/tBIq/yXLQM54FfTJ5kmBpOuCVot4/mWY+VhMx1+dyWjs8T
	 2jB/QOx+zkCz/s3G1M9P7Kf24ATOG73fD9OMkoGhgRIDWZDlI0C0iPRFpCDmffFqP+F26
	 fbOEXFhpUMIu4PGMvUKRlWcTCygKIr06Szk8jkLi5Tr0OsjpbwQS+xcBJt1mNM2gSbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391846;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yxrFzR0S7seoiD1y/so+ARVwcUWk3fnCzJErazV1zz8=;
	b=FujU4aTF7jSyif+gFkv3SVZZlYNlBZaIPU7AXQPRJtgPTmLkNP0S0K5XMgO5xzTBnJ88
	 kL4NJSNQ9eoz/AEtKPn0lXiEf3XfdblPbg7CHQb/OVXAHDprCz7RCxWrSB51aJjFfIset
	 tx0Gp83ItUU5Tr4wS/7cxCNGXtwIXVZKpk/5IzH+SCWx0UKINGKILOrdBOJb+H3kuygv8
	 KbccrttU5hZbV0aO92mz8kWsSOd7z7MUeXctCGq22ll+jaHvGl7t3GKxPMzOrJYsLyxDM
	 kt60temrtg+6gXPMZVsp/ZUToXVvLt56J3hHQ0cE4NKzQcNSFErRVSv2qwTCMPee2Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Eb+MBnUt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.22
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011022.outbound.protection.outlook.com [52.101.65.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36781606A692;
	Fri,  4 Dec 2026 13:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36781606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Eb+MBnUt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n/Y23BouhnZuONQAdcPLYad77cRLXXxwgHIQ81AoHnLLL+ySNW1qvsSvDvjIRD6KMZT/SGqFXKHJLzKJGbEGcbbJxv6m3d2Ldu5XcCyChIcCY4Um3OBCUY6VUp1Up9s/WOIR5bXuJV6I3ICmVC8v+5i6lH7rID5wyEKRXKXxtT0sWuzAe9GqhKlPUa+JyJlfap4mqm2I8aAXR6zW7GNfYKU0obP9UDBLi7XH+KSWYKwHg2qnh7QWGT2CyGyCbtgm67W/yaFAt++/M5IHUhBsHVB21B97rI/nKyDzXGZ+UE/dAMlDg2/IHCpYrUsbIlS5m47LnK3IN/Jmico+LAphBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yxrFzR0S7seoiD1y/so+ARVwcUWk3fnCzJErazV1zz8=;
 b=fa7FyqZTuOoGczlxyR8umQuoXZJIZ+W/z2J2gBotB0V60kFHQcPbXz2UDbDQ/r0fQMaF3RKHdXiuAj6X+WTB1etdG/vpdrYAOXOjzaT5+ipOtJTOco5ZHtFLlyL64kr7E6X75DrARMxpkYUf7aY//a/N6OtlyziTnj8UNx7aZI+W7kYzWJ/KrFmuyz37IpaO1hKl6onnTTPGE6URWt2gBCw5vfHDhp/VnYyLARQIdRGf1jRMUcXbAIFZzctRTOBdX+nl1rYdz18LNIkPgEx5aq2x5B8DOJsd81XazXOYsXPnzEGKY0zwx5VC84SC6I7zSDYAC1vdkpei2ycTKvp3Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yxrFzR0S7seoiD1y/so+ARVwcUWk3fnCzJErazV1zz8=;
 b=Eb+MBnUt1xG8fbEY9+soX4MDeo1o0tsn/VwnSkLRx4YsWxMvxfJGOkAtDo3rNIaHuDz8ykeIaGxC3CJtymMh/YKDJ/iakjE0XI8ChPUoaSuriU5yW4G+tEsMuQyPfeC0HqqMOjwoFsJK6b4VFfcoUqWk3NbmB6CijWEjaowFuce9ThrjK0WJo99rz6K6U7SxVHQhjcMphbawrCly6aRY0+GWk3WMLoVOm6V+XOvasksCkOg167YqGsqYYA/DqxLuwurqqHHgElHLO8B5BYauTL8H9MPudsatTbouiS/4zAB6Hi++Hp7XsLP9WSgOaXHbHYH6dBo3czK4W02c701R8Q==
Received: from PR1P264CA0147.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:346::7)
 by AS4PR10MB5575.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4ce::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 13:43:59 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:346:cafe::2) by PR1P264CA0147.outlook.office365.com
 (2603:10a6:102:346::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:43:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:43:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:03 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:55 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:50 +0100
Subject: [PATCH v2 08/11] media: stm32: dcmipp: addition of a statistics
 capture device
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-8-73b25e8961d7@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|AS4PR10MB5575:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e5650c1-c573-4dd3-e190-08df520ca63f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|23010399003|376014|36860700016|6133799003|22082099003|18002099003|3023799007|261009223027099003|261021135927099003|261022113327099003|261021133027099003|261028144727099003|56012099006|11063799006|261022105027099003|10067099003|261026121527099003|261026135527099003|261026140227099003|261021121427099003|261022115727099003|261021123027099003|261102123227099003|261009221227099003|261022075727099003|261026130827099003|261021130227099003;
X-Microsoft-Antispam-Message-Info:
	+sVA2tWdy02Gw8lf/11bPD/BFibKiRN2FdhWZdG4/beVdhz5wMvo/nkk6RvZrF09mAKT54mf4pqEruejxZBiHBXmty3wNbhAQTtI0QB1ybHkBrvjyA+ylGIZaChWqUUBBgynQi2s+/284cTbC++ZoPRMlVW6vgb9p7gOKKFtSflx0IBWm1yfPhWXTVgX3unsbnynY+quuv2oO6SODJw2bDGXgaSuuwgeDJNt8WoOJJarQF11dLi4sBfPIR5ejNCi28Hqn3IdTHT84YbPDInxFma6NZa2W2XItT3sjnuiRTjKW4gNA8bS1jKz2C9xU092kqfYp/dM2T0nGzFTwPaeNjIi8zrtOwXJtHNX7rjZMlrI8T+zT1az6gGfe4ezcTIRvUUFHnETg1LmMiBSLNWSK5Ujrl/aX8Uo123Jp60BP3wG+C+6Vx5OR8PO+Rh2R2IaM37HhNvAKbk628HIoi9LYpjFF3TyvIfh43qiU/4EKh8dYiGiFEwvs75Yh+Y1T/3JR8Snc6hxqDT/IOkNtQGIGPDoNYDWogVmiTqaJbZ1vu/8o9nJSgK3Fkugg/PX9/7FWXy7DZ1bKjRcTR/Mhd4jzK92oldk8NhTuNpVEusLlPTQ2/9ntz2HrDU3DcXvA8W8y7z5T6+TTyXS/5Nhr4Uh3vTFdTAKb28VsLPYDEYCL7SitWZDDA170A41VZzgpdVUZhdZgbuZJaa7/iLtTLciTw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(23010399003)(376014)(36860700016)(6133799003)(22082099003)(18002099003)(3023799007)(261009223027099003)(261021135927099003)(261022113327099003)(261021133027099003)(261028144727099003)(56012099006)(11063799006)(261022105027099003)(10067099003)(261026121527099003)(261026135527099003)(261026140227099003)(261021121427099003)(261022115727099003)(261021123027099003)(261102123227099003)(261009221227099003)(261022075727099003)(261026130827099003)(261021130227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Q6SDXbPI+Gddh7o4PNiWvEt4PT3T2lRtgDIgw+cvehcGHntWrv8jp6ei5a5Ff5uJygG9yOnmJeFvMiHbuGBSDQlsdp8CLc4MQsNSuh2yf6tZtTv+H6SW7Tgr3iDEQUrdFJWkSc3xzEijtXjS2fd9Uxsrgz0leqMD8cIHJcNz50k5K5H8EuHgpj7agv6yW3DGGObvOkrcLFZI74/VEH4zTnUQyminQ/HNu7EAgqA9mZ7QjCN7XBpuV7pWeRXCZW2PeiaRADsmtBKzbI7O9f4pUq7EoXw6zNiabAOC8Ljy4KIEmQ3xKUJH4f3B2+lkGIltclmJ02z04bHsXoeFie2FlcdtZNuUeemqMNHwVyzQlwCuTf1ztdxTGHWBFnzrGprlcX2eEFJD4IE1f4eU+xmEiJEK7vdxg9fWHHv9aZTlhJ5fBcAoOEMqfjEPKR7cXy3H
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:43:59.1814
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e5650c1-c573-4dd3-e190-08df520ca63f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5575

This commit adds the statistics capture device from which
application are able to grab buffers containing structured
frame statistics gathered by the DCMIPP ISP block.

The statistics produced depends on configuration done via the
ISP parameter buffer given by the video output device for ISP
parameters.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 drivers/media/platform/st/stm32/Kconfig            |   2 +
 .../media/platform/st/stm32/stm32-dcmipp/Makefile  |   2 +-
 .../platform/st/stm32/stm32-dcmipp/dcmipp-common.h |  56 ++
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    |   1 +
 .../st/stm32/stm32-dcmipp/dcmipp-statcap.c         | 773 +++++++++++++++++++++
 5 files changed, 833 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/Kconfig b/drivers/media/platform/st/stm32/Kconfig
index f12e67bcc9bc..8ac1b1943e15 100644
--- a/drivers/media/platform/st/stm32/Kconfig
+++ b/drivers/media/platform/st/stm32/Kconfig
@@ -37,6 +37,8 @@ config VIDEO_STM32_DCMIPP
 	depends on ARCH_STM32 || COMPILE_TEST
 	select MEDIA_CONTROLLER
 	select VIDEOBUF2_DMA_CONTIG
+	select V4L2_ISP
+	select VIDEOBUF2_VMALLOC
 	select VIDEO_V4L2_SUBDEV_API
 	select V4L2_FWNODE
 	help
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile b/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile
index e35d45a0aca2..7af3c68cebdf 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 stm32-dcmipp-y := dcmipp-core.o dcmipp-common.o dcmipp-input.o dcmipp-byteproc.o dcmipp-capture.o
-stm32-dcmipp-y += dcmipp-pixelcommon.o dcmipp-isp.o dcmipp-pixelproc.o
+stm32-dcmipp-y += dcmipp-pixelcommon.o dcmipp-isp.o dcmipp-pixelproc.o dcmipp-statcap.o
 
 obj-$(CONFIG_VIDEO_STM32_DCMIPP) += stm32-dcmipp.o
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index 21ee903ae3a8..3a1e3085128f 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -19,6 +19,8 @@
 #include <media/v4l2-fwnode.h>
 #include <media/videobuf2-core.h>
 
+#include <uapi/linux/media/st/dcmipp_config.h>
+
 #define DCMIPP_PDEV_NAME "dcmipp"
 
 #define DCMIPP_FRAME_MAX_WIDTH 4096
@@ -270,6 +272,10 @@ struct dcmipp_isp_device {
 	u32 sink_code;
 	struct v4l2_rect sink_compose;
 
+	/* Statistics extraction configuration set by the isp-params device */
+	struct stm32_dcmipp_params_stat stat_cfg;
+	bool stat_cfg_updated;
+
 	u32 frame_sequence;
 
 	u32 vsync_mask;
@@ -287,6 +293,52 @@ struct dcmipp_pixelproc_device {
 	u32 pipe_id;
 };
 
+/* This structure describe the state right after the VSYNC comes */
+enum stat_capture_state {
+	COLD_START,		/* Shadow: AVERAGE (RGB), Physical: stopped */
+	/* Full capture profile */
+	PHY_AV_RGB_SHA_BIN_0,	/* Shadow: BIN_0, Physical: AVERAGE (RGB) */
+	PHY_BIN_0_SHA_BIN_1,	/* Shadow: BIN_1, Physical: BIN_0 */
+	PHY_BIN_1_SHA_BIN_2,	/* Shadow: BIN_2, Physical: BIN_1 */
+	PHY_BIN_2_SHA_BIN_3,	/* Shadow: BIN_3, Physical: BIN_2 */
+	PHY_BIN_3_SHA_AV_RGB,	/* Shadow: AVERAGE (RGB), Physical: BIN_3 */
+	/* Average pre-post profile */
+	PHY_AV_RGB,	/* Shadow: AVERAGE (RGB), Physical: AVERAGE (RGB) */
+	AV_READ,	/* Capturing AVERAGE / Accumulators with valid AVERAGE */
+};
+
+struct dcmipp_statcap_device {
+	struct dcmipp_ent_device ved;
+	struct video_device vdev;
+	struct device *dev;
+	struct media_pad pad;
+	struct vb2_queue queue;
+	struct list_head buffers;
+	/* Protects the access of variables shared within the interrupt */
+	spinlock_t irqlock;
+	/* Protect this data structure */
+	struct mutex lock;
+	struct v4l2_subdev *s_subdev;
+	struct media_pad *s_pad;
+	u32 frame_format;
+	struct v4l2_rect stat_region;
+	u32 stat_location;
+	bool stat_ready;
+	/* Set while the irq thread may access registers, protected by irqlock */
+	bool streaming;
+
+	/* current and prev state of the capture stat machine */
+	enum stat_capture_state capture_state;
+	enum stat_capture_state prev_capture_state;
+
+	void __iomem *regs;
+
+	/* Local copy of statistics */
+	struct stm32_dcmipp_stats_avr_bins stat_pre;
+	struct stm32_dcmipp_stats_avr_bins stat_post;
+	u32 bad_pixel_count;
+};
+
 /**
  * dcmipp_pads_init - initialize pads
  *
@@ -410,5 +462,9 @@ struct dcmipp_ent_device *
 dcmipp_pixelproc_ent_init(const char *entity_name,
 			  struct dcmipp_device *dcmipp);
 void dcmipp_pixelproc_ent_release(struct dcmipp_ent_device *ved);
+struct dcmipp_ent_device *
+dcmipp_statcap_ent_init(const char *entity_name,
+			struct dcmipp_device *dcmipp);
+void dcmipp_statcap_ent_release(struct dcmipp_ent_device *ved);
 
 #endif
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index 4678b6fefafc..2d941f1e867c 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -502,6 +502,7 @@ struct dcmipp_ent_device *dcmipp_isp_ent_init(const char *entity_name,
 		return ERR_PTR(-ENOMEM);
 
 	isp->regs = dcmipp->regs;
+	isp->stat_cfg.bin_comp = STM32_DCMIPP_ISP_STAT_BIN_COMP_L;
 
 	/* Initialize ved and sd */
 	ret = dcmipp_ent_sd_register(&isp->ved, &isp->sd,
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-statcap.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-statcap.c
new file mode 100644
index 000000000000..48696dd8b57e
--- /dev/null
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-statcap.c
@@ -0,0 +1,773 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Driver for STM32 Digital Camera Memory Interface Pixel Processor
+ *
+ * Copyright (C) STMicroelectronics SA 2026
+ * Authors: Alain Volmat <alain.volmat@foss.st.com>
+ *          Fabien Dessenne <fabien.dessenne@foss.st.com>
+ *          Hugues Fruchet <hugues.fruchet@foss.st.com>
+ *          for STMicroelectronics.
+ */
+
+#include <linux/math64.h>
+#include <linux/pm_runtime.h>
+#include <media/v4l2-ioctl.h>
+#include <media/v4l2-isp.h>
+#include <media/v4l2-mc.h>
+#include <media/videobuf2-core.h>
+#include <media/videobuf2-vmalloc.h>
+
+#include "dcmipp-common.h"
+
+#define DCMIPP_STATS_BUF_SIZE	v4l2_isp_buffer_size(STM32_DCMIPP_STATS_MAX_SIZE)
+
+static const struct v4l2_isp_stats_block_type_info dcmipp_stats_blocks_info[] = {
+	[STM32_DCMIPP_STATS_BLOCK_TYPE_PRE] = {
+		.size = sizeof(struct stm32_dcmipp_stats_avr_bins),
+	},
+	[STM32_DCMIPP_STATS_BLOCK_TYPE_POST] = {
+		.size = sizeof(struct stm32_dcmipp_stats_avr_bins),
+	},
+	[STM32_DCMIPP_STATS_BLOCK_TYPE_BPR] = {
+		.size = sizeof(struct stm32_dcmipp_stats_bpr),
+	},
+};
+
+#define DCMIPP_P1BPRSR			0x828
+#define DCMIPP_P1BPRSR_BADCNT_MASK	GENMASK(11, 0)
+
+#define DCMIPP_P1STXCR(a)		(0x850 + ((a) * 0x4))
+#define DCMIPP_P1STXCR_ENABLE		BIT(0)
+#define DCMIPP_P1STXCR_BINS_SHIFT	2
+#define DCMIPP_P1STXCR_SRC_COMP_SHIFT	4
+#define DCMIPP_P1STXCR_SRC_LOC_PRE	0
+#define DCMIPP_P1STXCR_SRC_LOC_POST	1
+#define DCMIPP_P1STXCR_SRC_LOC_SHIFT	6
+#define DCMIPP_P1STXCR_MODE_AVERAGE	0
+#define DCMIPP_P1STXCR_MODE_BINS	BIT(7)
+
+#define DCMIPP_P1STSTR			0x85c
+#define DCMIPP_P1STSTR_HSTART_SHIFT	0
+#define DCMIPP_P1STSTR_HSTART_MASK	GENMASK(11, 0)
+#define DCMIPP_P1STSTR_VSTART_SHIFT	16
+#define DCMIPP_P1STSTR_VSTART_MASK	GENMASK(27, 16)
+
+#define DCMIPP_P1STSZR			0x860
+#define DCMIPP_P1STSZR_HSIZE_SHIFT	0
+#define DCMIPP_P1STSZR_HSIZE_MASK	GENMASK(11, 0)
+#define DCMIPP_P1STSZR_VSIZE_SHIFT	16
+#define DCMIPP_P1STSZR_VSIZE_MASK	GENMASK(27, 16)
+#define DCMIPP_P1STSZR_ENABLE		BIT(31)
+
+#define DCMIPP_P1STXSR(a)		(0x864 + ((a) * 0x4))
+
+struct dcmipp_buf {
+	struct vb2_v4l2_buffer	vb;
+	struct list_head	list;
+};
+
+enum component {
+	COMP_RED = 0,
+	COMP_GREEN,
+	COMP_BLUE,
+};
+
+static int dcmipp_statcap_get_subdev_pad(struct dcmipp_statcap_device *vcap,
+					 struct v4l2_subdev **s_subdev,
+					 struct media_pad **s_pad)
+{
+	struct media_pad *pad;
+
+	if (!vcap->s_subdev || !vcap->s_pad) {
+		pad = media_pad_remote_pad_first(&vcap->vdev.entity.pads[0]);
+		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
+			return -EINVAL;
+		vcap->s_subdev = media_entity_to_v4l2_subdev(pad->entity);
+		vcap->s_pad = pad;
+	}
+
+	if (s_subdev)
+		*s_subdev = vcap->s_subdev;
+	if (s_pad)
+		*s_pad = vcap->s_pad;
+
+	return 0;
+}
+
+static int dcmipp_statcap_querycap(struct file *file, void *priv,
+				   struct v4l2_capability *cap)
+{
+	strscpy(cap->driver, DCMIPP_PDEV_NAME, sizeof(cap->driver));
+	strscpy(cap->card, KBUILD_MODNAME, sizeof(cap->card));
+
+	return 0;
+}
+
+static int dcmipp_statcap_g_fmt_meta_cap(struct file *file, void *priv,
+					 struct v4l2_format *f)
+{
+	struct v4l2_meta_format *meta = &f->fmt.meta;
+
+	memset(meta, 0, sizeof(*meta));
+	meta->dataformat = V4L2_META_FMT_ST_DCMIPP_ISP_STAT;
+	meta->buffersize = DCMIPP_STATS_BUF_SIZE;
+
+	return 0;
+}
+
+static int dcmipp_statcap_enum_fmt_meta_cap(struct file *file, void *priv,
+					    struct v4l2_fmtdesc *f)
+{
+	if (f->index > 0)
+		return -EINVAL;
+
+	if (f->mbus_code && f->mbus_code != MEDIA_BUS_FMT_METADATA_FIXED)
+		return -EINVAL;
+
+	f->pixelformat = V4L2_META_FMT_ST_DCMIPP_ISP_STAT;
+
+	return 0;
+}
+
+static const struct v4l2_file_operations dcmipp_statcap_fops = {
+	.owner		= THIS_MODULE,
+	.open		= v4l2_fh_open,
+	.release	= vb2_fop_release,
+	.poll		= vb2_fop_poll,
+	.unlocked_ioctl = video_ioctl2,
+	.mmap           = vb2_fop_mmap,
+};
+
+static const struct v4l2_ioctl_ops dcmipp_statcap_ioctl_ops = {
+	.vidioc_querycap = dcmipp_statcap_querycap,
+
+	.vidioc_enum_fmt_meta_cap = dcmipp_statcap_enum_fmt_meta_cap,
+	.vidioc_g_fmt_meta_cap = dcmipp_statcap_g_fmt_meta_cap,
+	.vidioc_s_fmt_meta_cap = dcmipp_statcap_g_fmt_meta_cap,
+	.vidioc_try_fmt_meta_cap = dcmipp_statcap_g_fmt_meta_cap,
+
+	.vidioc_reqbufs = vb2_ioctl_reqbufs,
+	.vidioc_create_bufs = vb2_ioctl_create_bufs,
+	.vidioc_prepare_buf = vb2_ioctl_prepare_buf,
+	.vidioc_querybuf = vb2_ioctl_querybuf,
+	.vidioc_qbuf = vb2_ioctl_qbuf,
+	.vidioc_dqbuf = vb2_ioctl_dqbuf,
+	.vidioc_expbuf = vb2_ioctl_expbuf,
+	.vidioc_streamon = vb2_ioctl_streamon,
+	.vidioc_streamoff = vb2_ioctl_streamoff,
+};
+
+static int dcmipp_statcap_start_streaming(struct vb2_queue *vq,
+					  unsigned int count)
+{
+	struct dcmipp_statcap_device *vcap = vb2_get_drv_priv(vq);
+	struct media_entity *entity = &vcap->vdev.entity;
+	struct dcmipp_buf *buf, *node;
+	struct v4l2_subdev *s_subdev;
+	struct media_pad *s_pad;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(vcap->dev);
+	if (ret < 0) {
+		dev_err(vcap->dev, "%s: Failed to start streaming, cannot get sync (%d)\n",
+			__func__, ret);
+		goto err_buffer_done;
+	}
+
+	ret = media_pipeline_start(entity->pads, &vcap->ved.dcmipp->pipe);
+	if (ret) {
+		dev_dbg(vcap->dev, "%s: Failed to start streaming, media pipeline start error (%d)\n",
+			__func__, ret);
+		goto err_pm_put;
+	}
+
+	/* Get pointer to the source subdev */
+	ret = dcmipp_statcap_get_subdev_pad(vcap, &s_subdev, &s_pad);
+	if (ret)
+		goto err_media_pipeline_stop;
+
+	/* Start all the elements within pipeline */
+	ret = v4l2_subdev_enable_streams(s_subdev, s_pad->index, BIT_ULL(0));
+	if (ret) {
+		dev_err(vcap->dev, "failed to start streaming (%d)\n", ret);
+		goto err_media_pipeline_stop;
+	}
+
+	spin_lock_irq(&vcap->irqlock);
+	vcap->capture_state = COLD_START;
+	vcap->streaming = true;
+	spin_unlock_irq(&vcap->irqlock);
+
+	return 0;
+
+err_media_pipeline_stop:
+	media_pipeline_stop(entity->pads);
+err_pm_put:
+	pm_runtime_put(vcap->dev);
+err_buffer_done:
+	spin_lock_irq(&vcap->irqlock);
+	/*
+	 * Return all buffers to vb2 in QUEUED state.
+	 * This will give ownership back to userspace
+	 */
+	list_for_each_entry_safe(buf, node, &vcap->buffers, list) {
+		list_del_init(&buf->list);
+		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_QUEUED);
+	}
+	spin_unlock_irq(&vcap->irqlock);
+
+	return ret;
+}
+
+/*
+ * Stop the stream engine. Any remaining buffers in the stream queue are
+ * dequeued and passed on to the vb2 framework marked as STATE_ERROR.
+ */
+static void dcmipp_statcap_stop_streaming(struct vb2_queue *vq)
+{
+	struct dcmipp_statcap_device *vcap = vb2_get_drv_priv(vq);
+	struct dcmipp_buf *buf, *node;
+	struct v4l2_subdev *s_subdev;
+	struct media_pad *s_pad;
+	int ret;
+
+	spin_lock_irq(&vcap->irqlock);
+	vcap->streaming = false;
+	vcap->capture_state = COLD_START;
+	spin_unlock_irq(&vcap->irqlock);
+
+	ret = dcmipp_statcap_get_subdev_pad(vcap, &s_subdev, &s_pad);
+	if (ret) {
+		dev_warn(vcap->dev, "Failed to get source subdev / pad\n");
+		return;
+	}
+
+	ret = v4l2_subdev_disable_streams(s_subdev, s_pad->index, BIT_ULL(0));
+	if (ret)
+		dev_err(vcap->dev, "failed to stop streaming (%d)\n", ret);
+
+	/* Stop the media pipeline */
+	media_pipeline_stop(vcap->vdev.entity.pads);
+
+	spin_lock_irq(&vcap->irqlock);
+
+	/* Return all queued buffers to vb2 in ERROR state */
+	list_for_each_entry_safe(buf, node, &vcap->buffers, list) {
+		list_del_init(&buf->list);
+		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
+	}
+	INIT_LIST_HEAD(&vcap->buffers);
+
+	spin_unlock_irq(&vcap->irqlock);
+
+	pm_runtime_put(vcap->dev);
+}
+
+static int dcmipp_statcap_buf_prepare(struct vb2_buffer *vb)
+{
+	if (vb2_plane_size(vb, 0) < DCMIPP_STATS_BUF_SIZE)
+		return -EINVAL;
+
+	vb2_set_plane_payload(vb, 0, DCMIPP_STATS_BUF_SIZE);
+
+	return 0;
+}
+
+static void dcmipp_statcap_buf_queue(struct vb2_buffer *vb2_buf)
+{
+	struct dcmipp_statcap_device *vcap = vb2_get_drv_priv(vb2_buf->vb2_queue);
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb2_buf);
+	struct dcmipp_buf *buf = container_of(vbuf, struct dcmipp_buf, vb);
+
+	spin_lock_irq(&vcap->irqlock);
+	list_add_tail(&buf->list, &vcap->buffers);
+	spin_unlock_irq(&vcap->irqlock);
+}
+
+static int dcmipp_statcap_queue_setup(struct vb2_queue *vq,
+				      unsigned int *nbuffers,
+				      unsigned int *nplanes,
+				      unsigned int sizes[],
+				      struct device *alloc_devs[])
+{
+	if (*nplanes)
+		return sizes[0] < DCMIPP_STATS_BUF_SIZE ? -EINVAL : 0;
+
+	*nplanes = 1;
+	sizes[0] = DCMIPP_STATS_BUF_SIZE;
+
+	return 0;
+}
+
+static int dcmipp_statcap_buf_init(struct vb2_buffer *vb)
+{
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	struct dcmipp_buf *buf = container_of(vbuf, struct dcmipp_buf, vb);
+
+	INIT_LIST_HEAD(&buf->list);
+
+	return 0;
+}
+
+static const struct vb2_ops dcmipp_statcap_qops = {
+	.start_streaming	= dcmipp_statcap_start_streaming,
+	.stop_streaming		= dcmipp_statcap_stop_streaming,
+	.buf_init		= dcmipp_statcap_buf_init,
+	.buf_prepare		= dcmipp_statcap_buf_prepare,
+	.buf_queue		= dcmipp_statcap_buf_queue,
+	.queue_setup		= dcmipp_statcap_queue_setup,
+};
+
+static void dcmipp_statcap_release(struct video_device *vdev)
+{
+	struct dcmipp_statcap_device *vcap =
+		container_of(vdev, struct dcmipp_statcap_device, vdev);
+
+	mutex_destroy(&vcap->lock);
+
+	kfree(vcap);
+}
+
+void dcmipp_statcap_ent_release(struct dcmipp_ent_device *ved)
+{
+	struct dcmipp_statcap_device *vcap =
+		container_of(ved, struct dcmipp_statcap_device, ved);
+
+	media_entity_cleanup(ved->ent);
+	vb2_video_unregister_device(&vcap->vdev);
+}
+
+static union stm32_dcmipp_stats_block *
+dcmipp_statcap_init_block(struct dcmipp_statcap_device *vcap,
+			  struct v4l2_isp_buffer *stats, unsigned int type)
+{
+	return (union stm32_dcmipp_stats_block *)
+		v4l2_isp_stats_init_block(vcap->dev, stats,
+					  dcmipp_stats_blocks_info,
+					  ARRAY_SIZE(dcmipp_stats_blocks_info),
+					  type, STM32_DCMIPP_STATS_MAX_SIZE);
+}
+
+static void
+dcmipp_statcap_fill_avr_bins(union stm32_dcmipp_stats_block *block,
+			     const struct stm32_dcmipp_stats_avr_bins *src)
+{
+	memcpy(block->avr_bins.average_rgb, src->average_rgb,
+	       sizeof(src->average_rgb));
+	memcpy(block->avr_bins.bins, src->bins, sizeof(src->bins));
+	block->avr_bins.reserved = 0;
+}
+
+static void dcmipp_statcap_buffer_done(struct dcmipp_statcap_device *vcap,
+				       struct dcmipp_buf *dcmipp_buf)
+{
+	const struct stm32_dcmipp_params_stat *cfg = &vcap->ved.dcmipp->isp->stat_cfg;
+	struct v4l2_isp_buffer *stats;
+	union stm32_dcmipp_stats_block *block;
+
+	stats = vb2_plane_vaddr(&dcmipp_buf->vb.vb2_buf, 0);
+	v4l2_isp_stats_init_buffer(stats, V4L2_ISP_VERSION_V1);
+
+	if (cfg->profile != STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_POST) {
+		block = dcmipp_statcap_init_block(vcap, stats,
+						  STM32_DCMIPP_STATS_BLOCK_TYPE_PRE);
+		if (IS_ERR(block))
+			goto err;
+		dcmipp_statcap_fill_avr_bins(block, &vcap->stat_pre);
+	}
+
+	if (cfg->profile != STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_PRE) {
+		block = dcmipp_statcap_init_block(vcap, stats,
+						  STM32_DCMIPP_STATS_BLOCK_TYPE_POST);
+		if (IS_ERR(block))
+			goto err;
+		dcmipp_statcap_fill_avr_bins(block, &vcap->stat_post);
+	}
+
+	block = dcmipp_statcap_init_block(vcap, stats,
+					  STM32_DCMIPP_STATS_BLOCK_TYPE_BPR);
+	if (IS_ERR(block))
+		goto err;
+	block->bpr.bad_pixel_count = vcap->bad_pixel_count;
+	block->bpr.reserved = 0;
+
+	vb2_set_plane_payload(&dcmipp_buf->vb.vb2_buf, 0,
+			      v4l2_isp_buffer_size(stats->data_size));
+	/*
+	 * Accumulators read upon this VSYNC contain values of the frame which
+	 * has just ended, that is the last frame used to build these stats
+	 */
+	dcmipp_buf->vb.sequence = vcap->ved.dcmipp->isp->frame_sequence - 1;
+	dcmipp_buf->vb.vb2_buf.timestamp = ktime_get_ns();
+	vb2_buffer_done(&dcmipp_buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
+	return;
+
+err:
+	vb2_buffer_done(&dcmipp_buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
+}
+
+static u32 dcmipp_statcap_get_src(u32 location, u32 comp)
+{
+	return (location << DCMIPP_P1STXCR_SRC_LOC_SHIFT) | (comp << DCMIPP_P1STXCR_SRC_COMP_SHIFT);
+}
+
+static void dcmipp_statcap_read_avg_stats(struct dcmipp_statcap_device *vcap)
+{
+	struct stm32_dcmipp_stats_avr_bins *avr_bins =
+		vcap->stat_location == DCMIPP_P1STXCR_SRC_LOC_PRE ? &vcap->stat_pre :
+								    &vcap->stat_post;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vcap->stat_pre.average_rgb); i++) {
+		/* 64 bits since the normalization overflows 32 bits */
+		u64 avg = reg_read(vcap, DCMIPP_P1STXSR(i));
+
+		/* Normalize values */
+		avg <<= 8;
+
+		/* Depending on the position & component, need to adjust in case of Bayer */
+		if (vcap->stat_location == DCMIPP_P1STXCR_SRC_LOC_PRE &&
+		    vcap->frame_format >= MEDIA_BUS_FMT_SBGGR8_1X8 &&
+		    vcap->frame_format <= MEDIA_BUS_FMT_SRGGB16_1X16) {
+			/* raw bayer: RGB component not present for all pixels */
+			if (i == COMP_RED || i == COMP_BLUE)
+				avg *= 4;
+			else if (i == COMP_GREEN)
+				avg *= 2;
+		}
+
+		/* Divide by number of pixels */
+		avr_bins->average_rgb[i] =
+			div_u64(avg, vcap->stat_region.width * vcap->stat_region.height);
+	}
+}
+
+static void dcmipp_statcap_config_area(struct dcmipp_statcap_device *vcap,
+				       const struct stm32_dcmipp_params_stat *cfg)
+{
+	const struct v4l2_rect *frame = &vcap->ved.dcmipp->isp->sink_compose;
+
+	if (cfg->width &&
+	    cfg->left + cfg->width <= frame->width &&
+	    cfg->top + cfg->height <= frame->height) {
+		vcap->stat_region.left = cfg->left;
+		vcap->stat_region.top = cfg->top;
+		vcap->stat_region.width = cfg->width;
+		vcap->stat_region.height = cfg->height;
+
+		reg_clear(vcap, DCMIPP_P1STSTR,
+			  DCMIPP_P1STSTR_HSTART_MASK | DCMIPP_P1STSTR_VSTART_MASK);
+		reg_set(vcap, DCMIPP_P1STSTR,
+			(cfg->left << DCMIPP_P1STSTR_HSTART_SHIFT) |
+			(cfg->top << DCMIPP_P1STSTR_VSTART_SHIFT));
+
+		reg_clear(vcap, DCMIPP_P1STSZR,
+			  DCMIPP_P1STSZR_HSIZE_MASK | DCMIPP_P1STSZR_VSIZE_MASK);
+		reg_set(vcap, DCMIPP_P1STSZR,
+			(cfg->width << DCMIPP_P1STSZR_HSIZE_SHIFT) |
+			(cfg->height << DCMIPP_P1STSZR_VSIZE_SHIFT) |
+			DCMIPP_P1STSZR_ENABLE);
+		return;
+	}
+
+	if (cfg->width)
+		dev_dbg(vcap->dev, "Stat area not fitting into frame, using whole frame\n");
+
+	/* Statistics computed over the whole frame */
+	vcap->stat_region = *frame;
+	reg_clear(vcap, DCMIPP_P1STSZR, DCMIPP_P1STSZR_ENABLE);
+}
+
+static void dcmipp_statcap_update_local_buf(struct dcmipp_statcap_device *vcap)
+{
+	const struct stm32_dcmipp_params_stat *cfg = &vcap->ved.dcmipp->isp->stat_cfg;
+	struct stm32_dcmipp_stats_avr_bins *avr_bins =
+		vcap->stat_location == DCMIPP_P1STXCR_SRC_LOC_PRE ? &vcap->stat_pre :
+								    &vcap->stat_post;
+	int i;
+
+	/* Read the bad pixel count stat and store it locally */
+	vcap->bad_pixel_count = reg_read(vcap, DCMIPP_P1BPRSR) &
+					 DCMIPP_P1BPRSR_BADCNT_MASK;
+
+	/*
+	 * This is the core function for statistic extraction, within the
+	 * irq thread, on EACH VSYNC we update the shadow registers to
+	 * read accumulators values, (except on first few frames), store
+	 * them into the internal structure, and update the shadow registers
+	 * to be able to get new values 2 VSYNCs after (the values read at
+	 * the next VSYNC being already based on the configuration that has
+	 * just been written on the previous VSYNC
+	 */
+	switch (vcap->capture_state) {
+	case COLD_START:
+		vcap->stat_ready = false;
+		memset(&vcap->stat_pre, 0, sizeof(vcap->stat_pre));
+		memset(&vcap->stat_post, 0, sizeof(vcap->stat_post));
+
+		/* Get frame format info from ISP sink pad */
+		vcap->frame_format = vcap->ved.dcmipp->isp->sink_code;
+
+		dcmipp_statcap_config_area(vcap, cfg);
+
+		/*
+		 * All stats profile starts from the PRE statistics, except the
+		 * AVERAGE POST
+		 */
+		if (cfg->profile == STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_POST)
+			vcap->stat_location = DCMIPP_P1STXCR_SRC_LOC_POST;
+		else
+			vcap->stat_location = DCMIPP_P1STXCR_SRC_LOC_PRE;
+		/*
+		 * We've just started, set control registers to capture
+		 * AVERAGES (RGB) and leave
+		 */
+		for (i = 0; i < 3; i++)
+			reg_write(vcap, DCMIPP_P1STXCR(i),
+				  DCMIPP_P1STXCR_MODE_AVERAGE |
+				  dcmipp_statcap_get_src(vcap->stat_location, i) |
+				  cfg->avg_filter << DCMIPP_P1STXCR_BINS_SHIFT |
+				  DCMIPP_P1STXCR_ENABLE);
+		break;
+
+	case PHY_AV_RGB_SHA_BIN_0:
+		/* Set control registers to capture the 1st set of BINS */
+		for (i = 0; i < 3; i++)
+			reg_write(vcap, DCMIPP_P1STXCR(i),
+				  DCMIPP_P1STXCR_MODE_BINS |
+				  dcmipp_statcap_get_src(vcap->stat_location, cfg->bin_comp) |
+				  0 << DCMIPP_P1STXCR_BINS_SHIFT |
+				  DCMIPP_P1STXCR_ENABLE);
+
+		if (vcap->prev_capture_state == PHY_BIN_3_SHA_AV_RGB) {
+			/* The data capture refer to the previous location */
+			avr_bins = !(vcap->stat_location == DCMIPP_P1STXCR_SRC_LOC_PRE) ?
+					&vcap->stat_pre : &vcap->stat_post;
+			/* Accumulators contains the 4th set of BINS */
+			for (i = 0; i < 3; i++)
+				avr_bins->bins[i + 9] = reg_read(vcap, DCMIPP_P1STXSR(i));
+			/* By the time we get the 4th POST BINS, stat_location is again in PRE */
+			if (vcap->stat_location == DCMIPP_P1STXCR_SRC_LOC_PRE)
+				vcap->stat_ready = true;
+		}
+		break;
+
+	case PHY_BIN_0_SHA_BIN_1:
+		/* Set control registers to capture the 2nd set of BINS */
+		for (i = 0; i < 3; i++)
+			reg_write(vcap, DCMIPP_P1STXCR(i),
+				  DCMIPP_P1STXCR_MODE_BINS |
+				  dcmipp_statcap_get_src(vcap->stat_location, cfg->bin_comp) |
+				  1 << DCMIPP_P1STXCR_BINS_SHIFT |
+				  DCMIPP_P1STXCR_ENABLE);
+
+		/* Accumulators contains the AVERAGES (RGB) */
+		dcmipp_statcap_read_avg_stats(vcap);
+		break;
+
+	case PHY_BIN_1_SHA_BIN_2:
+		/* Set control registers to capture the 3rd set of BINS */
+		for (i = 0; i < 3; i++)
+			reg_write(vcap, DCMIPP_P1STXCR(i),
+				  DCMIPP_P1STXCR_MODE_BINS |
+				  dcmipp_statcap_get_src(vcap->stat_location, cfg->bin_comp) |
+				  2 << DCMIPP_P1STXCR_BINS_SHIFT |
+				  DCMIPP_P1STXCR_ENABLE);
+
+		/* Accumulators contains the 1st set of BINS */
+		for (i = 0; i < 3; i++)
+			avr_bins->bins[i] = reg_read(vcap, DCMIPP_P1STXSR(i));
+		break;
+
+	case PHY_BIN_2_SHA_BIN_3:
+		/* Set control registers to capture the 4th set of BINS */
+		for (i = 0; i < 3; i++)
+			reg_write(vcap, DCMIPP_P1STXCR(i),
+				  DCMIPP_P1STXCR_MODE_BINS |
+				  dcmipp_statcap_get_src(vcap->stat_location, cfg->bin_comp) |
+				  3 << DCMIPP_P1STXCR_BINS_SHIFT |
+				  DCMIPP_P1STXCR_ENABLE);
+
+		/* Accumulators contains the 2nd set of BINS */
+		for (i = 0; i < 3; i++)
+			avr_bins->bins[i + 3] = reg_read(vcap, DCMIPP_P1STXSR(i));
+		break;
+
+	case PHY_BIN_3_SHA_AV_RGB:
+		/* Set control registers to capture the AVERAGES (RGB) */
+		for (i = 0; i < 3; i++)
+			/* Usage of !location is on purpose to switch to the other location */
+			reg_write(vcap, DCMIPP_P1STXCR(i),
+				  DCMIPP_P1STXCR_MODE_AVERAGE |
+				  dcmipp_statcap_get_src(!vcap->stat_location, i) |
+				  cfg->avg_filter << DCMIPP_P1STXCR_BINS_SHIFT |
+				  DCMIPP_P1STXCR_ENABLE);
+
+		/* Accumulators contains the 3rd set of BINS */
+		for (i = 0; i < 3; i++)
+			avr_bins->bins[i + 6] = reg_read(vcap, DCMIPP_P1STXSR(i));
+		break;
+
+	case AV_READ:
+		/* State used for the AVERAGE PRE capture mode */
+		dcmipp_statcap_read_avg_stats(vcap);
+		vcap->stat_ready = true;
+		break;
+
+	default:
+		break;
+	}
+
+	/* Update the capture_state & prev_capture_state */
+	switch (cfg->profile) {
+	case STM32_DCMIPP_ISP_STAT_PROFILE_FULL:
+		vcap->prev_capture_state = vcap->capture_state;
+		if (vcap->capture_state < PHY_BIN_3_SHA_AV_RGB) {
+			vcap->capture_state++;
+		} else {
+			vcap->stat_location = !vcap->stat_location;
+			vcap->capture_state = PHY_AV_RGB_SHA_BIN_0;
+		}
+		break;
+
+	case STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_PRE:
+	case STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_POST:
+		if (vcap->capture_state == COLD_START)
+			vcap->capture_state = PHY_AV_RGB;
+		else if (vcap->capture_state == PHY_AV_RGB)
+			vcap->capture_state = AV_READ;
+		break;
+	}
+}
+
+static irqreturn_t dcmipp_statcap_irq_thread(int irq, void *arg)
+{
+	struct dcmipp_statcap_device *vcap =
+			container_of(arg, struct dcmipp_statcap_device, ved);
+	struct dcmipp_isp_device *isp = vcap->ved.dcmipp->isp;
+	struct dcmipp_buf *cur_buf = NULL;
+
+	/* The statistics state machine progresses once per frame */
+	if (!(vcap->ved.cmsr2 & isp->vsync_mask))
+		return IRQ_HANDLED;
+
+	spin_lock_irq(&vcap->irqlock);
+
+	/* We only do things if we are streaming */
+	if (!vcap->streaming) {
+		spin_unlock_irq(&vcap->irqlock);
+		return IRQ_HANDLED;
+	}
+
+	/* Restart the capture cycle upon statistics configuration change */
+	if (isp->stat_cfg_updated) {
+		isp->stat_cfg_updated = false;
+		vcap->capture_state = COLD_START;
+	}
+
+	dcmipp_statcap_update_local_buf(vcap);
+
+	/* If a full capture cycle has been done, output data to a buffer */
+	if (vcap->stat_ready) {
+		/* Get an available buffer */
+		if (!list_empty(&vcap->buffers)) {
+			cur_buf = list_first_entry(&vcap->buffers, struct dcmipp_buf, list);
+			list_del(&cur_buf->list);
+		}
+		if (cur_buf)
+			dcmipp_statcap_buffer_done(vcap, cur_buf);
+	}
+
+	spin_unlock_irq(&vcap->irqlock);
+
+	return IRQ_HANDLED;
+}
+
+struct dcmipp_ent_device *
+dcmipp_statcap_ent_init(const char *entity_name, struct dcmipp_device *dcmipp)
+{
+	struct dcmipp_statcap_device *vcap;
+	struct device *dev = dcmipp->dev;
+	struct video_device *vdev;
+	struct vb2_queue *q;
+	int ret = 0;
+
+	/* Allocate the dcmipp_statcap_device struct */
+	vcap = kzalloc_obj(*vcap);
+	if (!vcap)
+		return ERR_PTR(-ENOMEM);
+
+	vcap->ved.dcmipp = dcmipp;
+
+	/* Initialize the media entity */
+	vcap->vdev.entity.name = entity_name;
+	vcap->vdev.entity.function = MEDIA_ENT_F_IO_V4L;
+	vcap->pad.flags = MEDIA_PAD_FL_SINK;
+	ret = media_entity_pads_init(&vcap->vdev.entity, 1, &vcap->pad);
+	if (ret)
+		goto err_free_vcap;
+
+	/* Initialize the lock */
+	mutex_init(&vcap->lock);
+
+	/* Initialize the vb2 queue */
+	q = &vcap->queue;
+	q->type = V4L2_BUF_TYPE_META_CAPTURE;
+	q->io_modes = VB2_MMAP | VB2_DMABUF;
+	q->lock = &vcap->lock;
+	q->drv_priv = vcap;
+	q->buf_struct_size = sizeof(struct dcmipp_buf);
+	q->ops = &dcmipp_statcap_qops;
+	q->mem_ops = &vb2_vmalloc_memops;
+	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+	q->min_queued_buffers = 1;
+	q->dev = dev;
+
+	ret = vb2_queue_init(q);
+	if (ret) {
+		dev_err(dev, "%s: vb2 queue init failed (err=%d)\n",
+			entity_name, ret);
+		goto err_clean_m_ent;
+	}
+
+	/* Initialize buffer list and its lock */
+	INIT_LIST_HEAD(&vcap->buffers);
+	spin_lock_init(&vcap->irqlock);
+
+	/* Fill the dcmipp_ent_device struct */
+	vcap->ved.ent = &vcap->vdev.entity;
+	vcap->ved.handler = NULL;
+	vcap->ved.thread_fn = dcmipp_statcap_irq_thread;
+	vcap->dev = dev;
+	vcap->regs = dcmipp->regs;
+
+	/* Initialize the video_device struct */
+	vdev = &vcap->vdev;
+	vdev->device_caps = V4L2_CAP_META_CAPTURE | V4L2_CAP_STREAMING |
+			    V4L2_CAP_IO_MC;
+	vdev->release = dcmipp_statcap_release;
+	vdev->fops = &dcmipp_statcap_fops;
+	vdev->ioctl_ops = &dcmipp_statcap_ioctl_ops;
+	vdev->lock = &vcap->lock;
+	vdev->queue = q;
+	vdev->v4l2_dev = &dcmipp->v4l2_dev;
+	strscpy(vdev->name, entity_name, sizeof(vdev->name));
+	video_set_drvdata(vdev, &vcap->ved);
+
+	/* Register the video_device with the v4l2 and the media framework */
+	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
+	if (ret) {
+		dev_err(dev, "%s: video register failed (err=%d)\n",
+			vcap->vdev.name, ret);
+		goto err_clean_m_ent;
+	}
+
+	return &vcap->ved;
+
+err_clean_m_ent:
+	media_entity_cleanup(&vcap->vdev.entity);
+err_free_vcap:
+	kfree(vcap);
+
+	return ERR_PTR(ret);
+}

-- 
2.34.1

