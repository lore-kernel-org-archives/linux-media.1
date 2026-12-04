Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391866;
	b=OIXE1QzsbIOHm+5GWdcDdP+O3tgzXhKXO7CR8pHX9sGZf2Ap6FPpxGQoCBl0PyUajTbN
	 bGF1mbQQG653WcK4V8fCxAbDw9wTgQ0OS946Llh6zVqzHasuj+Pw6zY0k/u9g1Qih4MHm
	 7Y2tguiDiOSXS7NP5fhXCcxvTVNWgWAd7l8Lw6CIuMzLS7idUZIAqplTYq9jPCp8KJo9k
	 OoUI8ZrlfLuA7X9RyZQ7BGyVlcWY7NYohGZI5Oy3VXjROocsxCFnYUR9fdofEkVoyRpbm
	 JHtczxj7terpqW36fJygForO1ov4Eqn1+xgkDA6kOBvbmmALH3iaTpMj2Jw3T0oN3pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391866;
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
	bh=wRDHvENjs61YK3KqIJdQD2YbMCNSgNWPqlP8e5lsqdM=;
	b=5p4SilJ4Xrelv2JOxW3ezbcw/1FzwerPKSW3Z6f9qhO5/YE1BTBcZ9LmMrhK1nLqZRpb
	 wpGyOMZZF7R14vxX/67KIFfIkYXSbfV+/gzZoE5oUlr4ZoLaqXrwIxVOMKU85X2RtS/zn
	 mcxQqhfueB8wJRMxIOPgBVVQL7E++DS1zlIAc6YE2151c4iVFxqX4UFeBelTnQ35DC3UY
	 a0e5f/BlTw0HHIMRY23ekENCFNrbNhG4PGGkq9G6Xb91pd+lgU1frRREnQvPoUw0ssmPC
	 SRsDRTfraahORLP7YQGONuHrOxhsdjRl8a+e/9UfSiBc0Lbpt31eJOqKrA+afW6sSeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=DgkNqUiZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013067.outbound.protection.outlook.com [40.107.162.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DF8606A32D;
	Fri,  4 Dec 2026 13:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DF8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=DgkNqUiZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HNvXSSL2qlUeOBhw3PHeXyOkEVJbI6gK/VgeQrWI2Yams+id7DXnHsuB1YUbM6GGlMCixS8pl8DsJ63rbdJMvT60vqEXCAleeWqDeR4+5usmdJ8OBdL/Br/4EW7YtTa2PVXmxDMWvqG1Vou1LQd19N2Rk57vZxydaqJT6Pv7vOoFqkxEXaEXtNJFM/jBCatg2m19BAD/hgdpMm3hI0PZXSNanaknfttHox2P1BPg28gGTbBQqeOEtWiqRKds/YteNl2NNno2i7+wsu/HO3qhsIlqweL5jfO29XDgsIBYsZjZUhkMB2jNjfZ7KAD2ATZh0mSwxRXbuK/4ZU8qtx+MGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wRDHvENjs61YK3KqIJdQD2YbMCNSgNWPqlP8e5lsqdM=;
 b=vRr6xy6jKoeEG71LZNgDjHnIjwXj7Gp+aruoc4e7bdQDyTG8WmMOSFcOXwqg3Ev9QiIN9dIXGgL+/OyqruyQ2UvrP+AIzMs+Qp0zzG6JXcab65OSs4yD4vIyjBhmpr7qpyOjDaeCwb5/GwtlhgpJ9pFjaA+0PraJbcVUIsfq04gsBlSLuKTpZ1gs04KvUmOjPOKmTakJLX+FXRIQne+f1pEVaVcKQO3AupPulZyyi5j2xCqkpFDhUoa+2wKFMxa+FQMFl0CPmesDsULAPuNDBmUziYG0I1WL3DZFf4oFNyWrAnwERai5uHUKYxekaSKztHEVQ61LjhLeH5sE1fxBsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wRDHvENjs61YK3KqIJdQD2YbMCNSgNWPqlP8e5lsqdM=;
 b=DgkNqUiZawBX2bdkV1B8yD0lRa8RDLepmBfPhI8aTmyQHmI5cqouJKNDk38suFvS0ZL/p7Ja5NWbuM8Whg3MFTEEwELVxn37qpAwy7K5RQUJCS/VMyVCPyl3L3zE8Sl0hWWp99bdlg4uFadnSD8p32blqdbiJCBr4gz0vjZ1F54drLCXqW1Oi2vlHE14retpBNOcy0EUHR+5OfIMA0zKnk1vXqc8FE2lbiW+8bCLfCScalN+SrWEQwPYFOajn9l6t0lswLirAIFEXZF8K311co8YlQhQ2onsDb0sEoZ4IuppY8bzl2EqYOu7ZP5bandm7FqtgKgANLSiSSlWjMdlJQ==
Received: from DU2PR04CA0066.eurprd04.prod.outlook.com (2603:10a6:10:232::11)
 by AMDPR10MB992271.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:70b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 13:44:19 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:232:cafe::7c) by DU2PR04CA0066.outlook.office365.com
 (2603:10a6:10:232::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:44:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:44:19 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:16 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:55 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:51 +0100
Subject: [PATCH v2 09/11] media: stm32: dcmipp: addition of isp param
 output device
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-9-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|AMDPR10MB992271:EE_
X-MS-Office365-Filtering-Correlation-Id: 199ec3f1-c240-408f-3d14-08df520cb22e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|6133799003|18002099003|22082099003|3023799007|261022105027099003|56012099006|11063799006|10067099003|261022075727099003|261022115727099003|261026130827099003|261021123027099003|261021135927099003|261021133027099003|261021121427099003|261021130227099003|261102123227099003|261022113327099003|261028144727099003|261009221227099003|261009223027099003|261026135527099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	bb8VqC9p1yZ4BJkXJQGPml/gkUjgr7x1/FsMXPWTNAiv1m13dqHYIgGhpciTJ4nn7kTulQVBqM9ARsZ1DIfujS1xGRtSegZ9L73eRqY5GIlwz1crAKfy+9goeavLygImrBncz3veYkfr/KAO/My83238Gb2rTQktKbn/85J/TMcZ7gYSsLgdueZ1gLVT5odNelEnnxYW3kUpqCPSbBiXKIzqBNynIl8fv6jEzHqzgXoWTbp5VX0uXv1v9z8hqxpPcNEynPkJqbcPNi5duOP+VSWmG/nJjqULPxQM5EcYG01pZiK/mdIUdAs2c8HEy1r0ZaXZ12hUXL8svQVMJLYF9BM0nSKH6stU2wvgGKTDrgZ9DDUYLfrYFnV9qdLgU2xuHJZSPQppIGJ+1V+7gzQst25lvWQx9CDypc5v+Yk+PBzKWtRby2KXuC0uV1r+dcNOskfrfRi5GaduFR2tSm11nDMujMoYeWgHkgbClBObO/DF+gZM/uJQbRVvdJvbypkTDBOFfJXSMnI5Ig1HYPoInZuJ7Ri8+JPMzD3M5tjRZ59UmTZIyRfoTD38Q3RscN0BgoqvErv5avAB6DH67ICCZR0VomrNYg1SVkedJ3KIFwkeEoacubtl4Bp08/hwjLjA84rG8dHVCJa97dTCxP5tL+vj83tZ2saYL6F1ro7xk3kboYvOiQSKxajm1C7RpVtfVtk4EMl0qE0gv1mDkRy4+A==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(6133799003)(18002099003)(22082099003)(3023799007)(261022105027099003)(56012099006)(11063799006)(10067099003)(261022075727099003)(261022115727099003)(261026130827099003)(261021123027099003)(261021135927099003)(261021133027099003)(261021121427099003)(261021130227099003)(261102123227099003)(261022113327099003)(261028144727099003)(261009221227099003)(261009223027099003)(261026135527099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RmfwTiD5cZTR+CPbrOWkq9KK8eHe3GI+amdb+ZlpoNIXrwXja0pY3YkM9iuDievsxNSAof7+UIILRWE3jPw3MO7+NhGv2iHex+uxJBjolI8l7ru2D2bkD5y0sKE1XgRQhjzKhf+47GnWYPdXnP7XGXxJRwzdKCeykMLJOKmVLshSmuKpVsGA6Xe+/bzfIEX3IZLHxkgEmRz4qxNx4dVLHxRDNwX0AH+V0uW1P/bNkE8vVSQDcGwWbemweGWV87ET3nKEkfyjXl0HuSe37hZwSZs9iutW7k9H2YnKPpiivPT0WdnJ7ve+JwEPugTZSBJZkFs29Ty2cOEaK2vvX3a+RlHzSVdHo3SFCD5rCjiKBiHijNNiLHte0EG2l1ILuKdrL05QPJz8medlCioI++posZrFfcV7wOraf9PqfgLvGVWFhHfqoIYRF/sOM0CI8mpO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:19.1155
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 199ec3f1-c240-408f-3d14-08df520cb22e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR10MB992271

Addition of the output metadata device used to inject ISP parameters.

The parameters buffer is in charge of configuring the ISP processing
blocks (such as demosaicing filter, exposure, contrast etc ..) but
also parameters used to generate the statistics via the stat capture
video device.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../media/platform/st/stm32/stm32-dcmipp/Makefile  |   2 +-
 .../platform/st/stm32/stm32-dcmipp/dcmipp-common.h |   4 +
 .../st/stm32/stm32-dcmipp/dcmipp-isp-params.c      | 860 +++++++++++++++++++++
 3 files changed, 865 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile b/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile
index 7af3c68cebdf..e6cf321994a5 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 stm32-dcmipp-y := dcmipp-core.o dcmipp-common.o dcmipp-input.o dcmipp-byteproc.o dcmipp-capture.o
-stm32-dcmipp-y += dcmipp-pixelcommon.o dcmipp-isp.o dcmipp-pixelproc.o dcmipp-statcap.o
+stm32-dcmipp-y += dcmipp-pixelcommon.o dcmipp-isp.o dcmipp-pixelproc.o dcmipp-statcap.o dcmipp-isp-params.o
 
 obj-$(CONFIG_VIDEO_STM32_DCMIPP) += stm32-dcmipp.o
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index 3a1e3085128f..226a2ab59445 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -466,5 +466,9 @@ struct dcmipp_ent_device *
 dcmipp_statcap_ent_init(const char *entity_name,
 			struct dcmipp_device *dcmipp);
 void dcmipp_statcap_ent_release(struct dcmipp_ent_device *ved);
+struct dcmipp_ent_device *
+dcmipp_isp_params_ent_init(const char *entity_name,
+			   struct dcmipp_device *dcmipp);
+void dcmipp_isp_params_ent_release(struct dcmipp_ent_device *ved);
 
 #endif
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp-params.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp-params.c
new file mode 100644
index 000000000000..b01aafda21ba
--- /dev/null
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp-params.c
@@ -0,0 +1,860 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Driver for STM32 Digital Camera Memory Interface Pixel Processor
+ *
+ * Copyright (C) STMicroelectronics SA 2023
+ * Authors: Alain Volmat <alain.volmat@foss.st.com>
+ *          Fabien Dessenne <fabien.dessenne@foss.st.com>
+ *          Hugues Fruchet <hugues.fruchet@foss.st.com>
+ *          for STMicroelectronics.
+ */
+
+#include <linux/iopoll.h>
+#include <linux/pm_runtime.h>
+#include <media/v4l2-ioctl.h>
+#include <media/v4l2-isp.h>
+#include <media/v4l2-mc.h>
+#include <media/videobuf2-core.h>
+#include <media/videobuf2-vmalloc.h>
+#include <uapi/linux/media/st/dcmipp_config.h>
+
+#include "dcmipp-common.h"
+
+#define DCMIPP_PARAMS_BUF_SIZE	v4l2_isp_buffer_size(STM32_DCMIPP_PARAMS_MAX_SIZE)
+
+struct dcmipp_buf {
+	struct vb2_v4l2_buffer	vb;
+	struct list_head	list;
+	/* Kernel copy of the parameters, protected against userspace changes */
+	struct v4l2_isp_buffer	*config;
+};
+
+struct dcmipp_isp_params_device {
+	struct dcmipp_ent_device ved;
+	struct video_device vdev;
+	struct device *dev;
+	struct media_pad pad;
+	struct vb2_queue queue;
+	struct list_head buffers;
+	/* Protects the access of variables shared within the interrupt */
+	spinlock_t irqlock;
+	/* mutex used as vdev and queue lock */
+	struct mutex lock;
+
+	void __iomem *regs;
+};
+
+static int dcmipp_isp_params_querycap(struct file *file, void *priv,
+				      struct v4l2_capability *cap)
+{
+	strscpy(cap->driver, DCMIPP_PDEV_NAME, sizeof(cap->driver));
+	strscpy(cap->card, KBUILD_MODNAME, sizeof(cap->card));
+
+	return 0;
+}
+
+static int dcmipp_isp_params_g_fmt_meta_out(struct file *file, void *priv,
+					    struct v4l2_format *f)
+{
+	struct v4l2_meta_format *meta = &f->fmt.meta;
+
+	if (f->type != V4L2_BUF_TYPE_META_OUTPUT)
+		return -EINVAL;
+
+	memset(meta, 0, sizeof(*meta));
+	meta->dataformat = V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS;
+	meta->buffersize = DCMIPP_PARAMS_BUF_SIZE;
+
+	return 0;
+}
+
+static int dcmipp_isp_params_enum_fmt_meta_out(struct file *file, void *priv,
+					       struct v4l2_fmtdesc *f)
+{
+	if (f->index > 0 || f->type != V4L2_BUF_TYPE_META_OUTPUT)
+		return -EINVAL;
+
+	if (f->mbus_code && f->mbus_code != MEDIA_BUS_FMT_METADATA_FIXED)
+		return -EINVAL;
+
+	f->pixelformat = V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS;
+
+	return 0;
+}
+
+static const struct v4l2_ioctl_ops dcmipp_isp_params_ioctl_ops = {
+	.vidioc_querycap = dcmipp_isp_params_querycap,
+
+	.vidioc_enum_fmt_meta_out = dcmipp_isp_params_enum_fmt_meta_out,
+	.vidioc_g_fmt_meta_out = dcmipp_isp_params_g_fmt_meta_out,
+	.vidioc_s_fmt_meta_out = dcmipp_isp_params_g_fmt_meta_out,
+	.vidioc_try_fmt_meta_out = dcmipp_isp_params_g_fmt_meta_out,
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
+/*
+ * Stop the stream engine. Any remaining buffers in the stream queue are
+ * dequeued and passed on to the vb2 framework marked as STATE_ERROR.
+ */
+static void dcmipp_isp_params_stop_streaming(struct vb2_queue *vq)
+{
+	struct dcmipp_isp_params_device *vout = vb2_get_drv_priv(vq);
+	struct dcmipp_buf *buf, *node;
+
+	spin_lock_irq(&vout->irqlock);
+
+	/* Return all queued buffers to vb2 in ERROR state */
+	list_for_each_entry_safe(buf, node, &vout->buffers, list) {
+		list_del_init(&buf->list);
+		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
+	}
+	INIT_LIST_HEAD(&vout->buffers);
+
+	spin_unlock_irq(&vout->irqlock);
+}
+
+static int dcmipp_isp_params_buf_prepare(struct vb2_buffer *vb);
+
+static void dcmipp_isp_params_buf_queue(struct vb2_buffer *vb2_buf)
+{
+	struct dcmipp_isp_params_device *vout =
+		vb2_get_drv_priv(vb2_buf->vb2_queue);
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb2_buf);
+	struct dcmipp_buf *buf = container_of(vbuf, struct dcmipp_buf, vb);
+
+	spin_lock_irq(&vout->irqlock);
+	list_add_tail(&buf->list, &vout->buffers);
+	spin_unlock_irq(&vout->irqlock);
+}
+
+static int dcmipp_isp_params_queue_setup(struct vb2_queue *vq,
+					 unsigned int *nbuffers,
+					 unsigned int *nplanes,
+					 unsigned int sizes[],
+					 struct device *alloc_devs[])
+{
+	if (*nplanes)
+		return sizes[0] < DCMIPP_PARAMS_BUF_SIZE ? -EINVAL : 0;
+
+	*nplanes = 1;
+	sizes[0] = DCMIPP_PARAMS_BUF_SIZE;
+
+	return 0;
+}
+
+static int dcmipp_isp_params_buf_init(struct vb2_buffer *vb)
+{
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	struct dcmipp_buf *buf = container_of(vbuf, struct dcmipp_buf, vb);
+
+	INIT_LIST_HEAD(&buf->list);
+
+	buf->config = kvmalloc(DCMIPP_PARAMS_BUF_SIZE, GFP_KERNEL);
+	if (!buf->config)
+		return -ENOMEM;
+
+	return 0;
+}
+
+static void dcmipp_isp_params_buf_cleanup(struct vb2_buffer *vb)
+{
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	struct dcmipp_buf *buf = container_of(vbuf, struct dcmipp_buf, vb);
+
+	kvfree(buf->config);
+	buf->config = NULL;
+}
+
+static const struct vb2_ops dcmipp_isp_params_qops = {
+	.stop_streaming		= dcmipp_isp_params_stop_streaming,
+	.buf_init		= dcmipp_isp_params_buf_init,
+	.buf_cleanup		= dcmipp_isp_params_buf_cleanup,
+	.buf_prepare		= dcmipp_isp_params_buf_prepare,
+	.buf_queue		= dcmipp_isp_params_buf_queue,
+
+	.queue_setup		= dcmipp_isp_params_queue_setup,
+};
+
+static void dcmipp_isp_params_release(struct video_device *vdev)
+{
+	struct dcmipp_isp_params_device *vout =
+		container_of(vdev, struct dcmipp_isp_params_device, vdev);
+
+	mutex_destroy(&vout->lock);
+
+	kfree(vout);
+}
+
+void dcmipp_isp_params_ent_release(struct dcmipp_ent_device *ved)
+{
+	struct dcmipp_isp_params_device *vout =
+		container_of(ved, struct dcmipp_isp_params_device, ved);
+
+	media_entity_cleanup(ved->ent);
+	vb2_video_unregister_device(&vout->vdev);
+}
+
+/*
+ * Blocks without ENABLE / DISABLE flag keep their current enable state.
+ * DISABLE blocks only contain their header.
+ */
+#define DCMIPP_PARAMS_IS_DISABLE(cfg) \
+	((cfg)->header.flags & V4L2_ISP_PARAMS_FL_BLOCK_DISABLE)
+
+static u32 dcmipp_isp_params_en(struct dcmipp_isp_params_device *vout, u32 reg,
+				u32 bit, u16 flags)
+{
+	if (flags & V4L2_ISP_PARAMS_FL_BLOCK_ENABLE)
+		return bit;
+	if (flags & V4L2_ISP_PARAMS_FL_BLOCK_DISABLE)
+		return 0;
+
+	return reg_read(vout, reg) & bit;
+}
+
+/* Blocks without enable bit can not be disabled */
+static int dcmipp_isp_params_valid_no_disable(struct device *dev,
+					      const struct v4l2_isp_block_header *block)
+{
+	if (block->flags & V4L2_ISP_PARAMS_FL_BLOCK_DISABLE) {
+		dev_dbg(dev, "Block type %u can not be disabled\n", block->type);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+#define DCMIPP_P1BPRCR			0x824
+#define DCMIPP_P1BPRCR_ENABLE		BIT(0)
+#define DCMIPP_P1BPRCR_STRENGTH_SHIFT	1
+#define DCMIPP_P1BPRCR_STRENGTH_MASK	0x07
+static int dcmipp_isp_params_valid_bpr(struct device *dev,
+				       const struct v4l2_isp_block_header *block)
+{
+	const struct stm32_dcmipp_params_bpr *cfg =
+		container_of(block, struct stm32_dcmipp_params_bpr, header);
+
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg))
+		return 0;
+
+	if (memchr_inv(cfg->reserved, 0, sizeof(cfg->reserved)))
+		return -EINVAL;
+
+	if (cfg->strength & ~DCMIPP_P1BPRCR_STRENGTH_MASK)
+		return -EINVAL;
+
+	return 0;
+}
+
+static void
+dcmipp_isp_params_apply_bpr(struct dcmipp_isp_params_device *vout,
+			    const struct stm32_dcmipp_params_bpr *cfg)
+{
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg)) {
+		reg_clear(vout, DCMIPP_P1BPRCR, DCMIPP_P1BPRCR_ENABLE);
+		return;
+	}
+
+	reg_write(vout, DCMIPP_P1BPRCR,
+		  dcmipp_isp_params_en(vout, DCMIPP_P1BPRCR,
+				       DCMIPP_P1BPRCR_ENABLE,
+				       cfg->header.flags) |
+		  cfg->strength << DCMIPP_P1BPRCR_STRENGTH_SHIFT);
+}
+
+#define DCMIPP_P1BLCCR			0x840
+#define DCMIPP_P1BLCCR_ENABLE		BIT(0)
+#define DCMIPP_P1BLCCR_BLCB_SHIFT	8
+#define DCMIPP_P1BLCCR_BLCG_SHIFT	16
+#define DCMIPP_P1BLCCR_BLCR_SHIFT	24
+static int dcmipp_isp_params_valid_blc(struct device *dev,
+				       const struct v4l2_isp_block_header *block)
+{
+	const struct stm32_dcmipp_params_blc *cfg =
+		container_of(block, struct stm32_dcmipp_params_blc, header);
+
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg))
+		return 0;
+
+	if (memchr_inv(cfg->reserved, 0, sizeof(cfg->reserved)))
+		return -EINVAL;
+
+	return 0;
+}
+
+static void
+dcmipp_isp_params_apply_blc(struct dcmipp_isp_params_device *vout,
+			    const struct stm32_dcmipp_params_blc *cfg)
+{
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg)) {
+		reg_clear(vout, DCMIPP_P1BLCCR, DCMIPP_P1BLCCR_ENABLE);
+		return;
+	}
+
+	reg_write(vout, DCMIPP_P1BLCCR,
+		  dcmipp_isp_params_en(vout, DCMIPP_P1BLCCR,
+				       DCMIPP_P1BLCCR_ENABLE,
+				       cfg->header.flags) |
+		  cfg->blc_r << DCMIPP_P1BLCCR_BLCR_SHIFT |
+		  cfg->blc_g << DCMIPP_P1BLCCR_BLCG_SHIFT |
+		  cfg->blc_b << DCMIPP_P1BLCCR_BLCB_SHIFT);
+}
+
+#define DCMIPP_P1EXCR1			0x844
+#define DCMIPP_P1EXCR1_ENABLE		BIT(0)
+#define DCMIPP_P1EXCR1_MULTR_SHIFT	20
+#define DCMIPP_P1EXCR1_SHFR_SHIFT	28
+#define DCMIPP_P1EXCR1_SHFR_MASK	0x07
+
+#define DCMIPP_P1EXCR2			0x848
+#define DCMIPP_P1EXCR2_MULTB_SHIFT	4
+#define DCMIPP_P1EXCR2_SHFB_SHIFT	12
+#define DCMIPP_P1EXCR2_MULTG_SHIFT	20
+#define DCMIPP_P1EXCR2_SHFG_SHIFT	28
+
+static int dcmipp_isp_params_valid_ex(struct device *dev,
+				      const struct v4l2_isp_block_header *block)
+{
+	const struct stm32_dcmipp_params_ex *cfg =
+		container_of(block, struct stm32_dcmipp_params_ex, header);
+
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg))
+		return 0;
+
+	if (memchr_inv(cfg->reserved, 0, sizeof(cfg->reserved)))
+		return -EINVAL;
+
+	if (cfg->shift_r & ~DCMIPP_P1EXCR1_SHFR_MASK ||
+	    cfg->shift_g & ~DCMIPP_P1EXCR1_SHFR_MASK ||
+	    cfg->shift_b & ~DCMIPP_P1EXCR1_SHFR_MASK)
+		return -EINVAL;
+
+	return 0;
+}
+
+static void
+dcmipp_isp_params_apply_ex(struct dcmipp_isp_params_device *vout,
+			   const struct stm32_dcmipp_params_ex *cfg)
+{
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg)) {
+		reg_clear(vout, DCMIPP_P1EXCR1, DCMIPP_P1EXCR1_ENABLE);
+		return;
+	}
+
+	reg_write(vout, DCMIPP_P1EXCR1,
+		  dcmipp_isp_params_en(vout, DCMIPP_P1EXCR1,
+				       DCMIPP_P1EXCR1_ENABLE,
+				       cfg->header.flags) |
+		  cfg->mult_r << DCMIPP_P1EXCR1_MULTR_SHIFT |
+		  cfg->shift_r << DCMIPP_P1EXCR1_SHFR_SHIFT);
+
+	reg_write(vout, DCMIPP_P1EXCR2,
+		  cfg->mult_b << DCMIPP_P1EXCR2_MULTB_SHIFT |
+		  cfg->shift_b << DCMIPP_P1EXCR2_SHFB_SHIFT |
+		  cfg->mult_g << DCMIPP_P1EXCR2_MULTG_SHIFT |
+		  cfg->shift_g << DCMIPP_P1EXCR2_SHFG_SHIFT);
+}
+
+#define DCMIPP_P1DMCR			0x870
+#define DCMIPP_P1DMCR_PEAK_SHIFT	16
+#define DCMIPP_P1DMCR_PEAK_MASK		0x07
+#define DCMIPP_P1DMCR_LINEV_SHIFT	20
+#define DCMIPP_P1DMCR_LINEV_MASK	0x07
+#define DCMIPP_P1DMCR_LINEH_SHIFT	24
+#define DCMIPP_P1DMCR_LINEH_MASK	0x07
+#define DCMIPP_P1DMCR_EDGE_SHIFT	28
+#define DCMIPP_P1DMCR_EDGE_MASK		0x07
+static int dcmipp_isp_params_valid_dm(struct device *dev,
+				      const struct v4l2_isp_block_header *block)
+{
+	const struct stm32_dcmipp_params_dm *cfg =
+		container_of(block, struct stm32_dcmipp_params_dm, header);
+	int ret;
+
+	ret = dcmipp_isp_params_valid_no_disable(dev, block);
+	if (ret)
+		return ret;
+
+	if (memchr_inv(cfg->reserved, 0, sizeof(cfg->reserved)))
+		return -EINVAL;
+
+	if (cfg->edge & ~DCMIPP_P1DMCR_EDGE_MASK ||
+	    cfg->lineh & ~DCMIPP_P1DMCR_LINEH_MASK ||
+	    cfg->linev & ~DCMIPP_P1DMCR_LINEV_MASK ||
+	    cfg->peak & ~DCMIPP_P1DMCR_PEAK_MASK)
+		return -EINVAL;
+
+	return 0;
+}
+
+static void
+dcmipp_isp_params_apply_dm(struct dcmipp_isp_params_device *vout,
+			   const struct stm32_dcmipp_params_dm *cfg)
+{
+	u32 dmcr, mask;
+
+	mask = DCMIPP_P1DMCR_PEAK_MASK << DCMIPP_P1DMCR_PEAK_SHIFT |
+	       DCMIPP_P1DMCR_LINEV_MASK << DCMIPP_P1DMCR_LINEV_SHIFT |
+	       DCMIPP_P1DMCR_LINEH_MASK << DCMIPP_P1DMCR_LINEH_SHIFT |
+	       DCMIPP_P1DMCR_EDGE_MASK << DCMIPP_P1DMCR_EDGE_SHIFT;
+
+	dmcr = reg_read(vout, DCMIPP_P1DMCR) & ~mask;
+	reg_write(vout, DCMIPP_P1DMCR, dmcr |
+		  cfg->peak << DCMIPP_P1DMCR_PEAK_SHIFT |
+		  cfg->lineh << DCMIPP_P1DMCR_LINEH_SHIFT |
+		  cfg->linev << DCMIPP_P1DMCR_LINEV_SHIFT |
+		  cfg->edge << DCMIPP_P1DMCR_EDGE_SHIFT);
+}
+
+#define DCMIPP_P1CCCR			0x880
+#define DCMIPP_P1CCCR_ENABLE		BIT(0)
+#define DCMIPP_P1CCCR_TYPE_YUV		0
+#define DCMIPP_P1CCCR_TYPE_RGB		BIT(1)
+#define DCMIPP_P1CCCR_CLAMP		BIT(2)
+#define DCMIPP_P1CCRR_RGB_MASK		0x7ff
+#define DCMIPP_P1CCRR_A_MASK		0x3ff
+#define DCMIPP_P1CCRR1			0x884
+#define DCMIPP_P1CCRR1_RG_SHIFT		16
+#define DCMIPP_P1CCRR1_RR_SHIFT		0
+#define DCMIPP_P1CCRR2			0x888
+#define DCMIPP_P1CCRR2_RA_SHIFT		16
+#define DCMIPP_P1CCRR2_RB_SHIFT		0
+#define DCMIPP_P1CCGR1			0x88c
+#define DCMIPP_P1CCGR1_GG_SHIFT		16
+#define DCMIPP_P1CCGR1_GR_SHIFT		0
+#define DCMIPP_P1CCGR2			0x890
+#define DCMIPP_P1CCGR2_GA_SHIFT		16
+#define DCMIPP_P1CCGR2_GB_SHIFT		0
+#define DCMIPP_P1CCBR1			0x894
+#define DCMIPP_P1CCBR1_BG_SHIFT		16
+#define DCMIPP_P1CCBR1_BR_SHIFT		0
+#define DCMIPP_P1CCBR2			0x898
+#define DCMIPP_P1CCBR2_BA_SHIFT		16
+#define DCMIPP_P1CCBR2_BB_SHIFT		0
+static int dcmipp_isp_params_valid_cc(struct device *dev,
+				      const struct v4l2_isp_block_header *block)
+{
+	const struct stm32_dcmipp_params_cc *cfg =
+		container_of(block, struct stm32_dcmipp_params_cc, header);
+
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg))
+		return 0;
+
+	if (cfg->reserved)
+		return -EINVAL;
+
+	if (cfg->clamp > STM32_DCMIPP_ISP_CC_CLAMP_YUV235)
+		return -EINVAL;
+
+	if (cfg->rr & ~DCMIPP_P1CCRR_RGB_MASK || cfg->rg & ~DCMIPP_P1CCRR_RGB_MASK ||
+	    cfg->rb & ~DCMIPP_P1CCRR_RGB_MASK || cfg->gr & ~DCMIPP_P1CCRR_RGB_MASK ||
+	    cfg->gg & ~DCMIPP_P1CCRR_RGB_MASK || cfg->gb & ~DCMIPP_P1CCRR_RGB_MASK ||
+	    cfg->br & ~DCMIPP_P1CCRR_RGB_MASK || cfg->bg & ~DCMIPP_P1CCRR_RGB_MASK ||
+	    cfg->bb & ~DCMIPP_P1CCRR_RGB_MASK || cfg->ra & ~DCMIPP_P1CCRR_A_MASK ||
+	    cfg->ga & ~DCMIPP_P1CCRR_A_MASK || cfg->ba & ~DCMIPP_P1CCRR_A_MASK)
+		return -EINVAL;
+
+	return 0;
+}
+
+static void
+dcmipp_isp_params_apply_cc(struct dcmipp_isp_params_device *vout,
+			   const struct stm32_dcmipp_params_cc *cfg)
+{
+	u32 cccr;
+
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg)) {
+		reg_clear(vout, DCMIPP_P1CCCR, DCMIPP_P1CCCR_ENABLE);
+		return;
+	}
+
+	cccr = dcmipp_isp_params_en(vout, DCMIPP_P1CCCR, DCMIPP_P1CCCR_ENABLE,
+				    cfg->header.flags);
+
+	if (cfg->clamp != STM32_DCMIPP_ISP_CC_CLAMP_DISABLED) {
+		cccr |= DCMIPP_P1CCCR_CLAMP;
+		cccr |= cfg->clamp == STM32_DCMIPP_ISP_CC_CLAMP_YUV235 ?
+			DCMIPP_P1CCCR_TYPE_YUV : DCMIPP_P1CCCR_TYPE_RGB;
+	}
+
+	reg_write(vout, DCMIPP_P1CCCR, cccr);
+	reg_write(vout, DCMIPP_P1CCRR1,
+		  cfg->rr << DCMIPP_P1CCRR1_RR_SHIFT |
+		  cfg->rg << DCMIPP_P1CCRR1_RG_SHIFT);
+	reg_write(vout, DCMIPP_P1CCRR2,
+		  cfg->ra << DCMIPP_P1CCRR2_RA_SHIFT |
+		  cfg->rb << DCMIPP_P1CCRR2_RB_SHIFT);
+	reg_write(vout, DCMIPP_P1CCGR1,
+		  cfg->gr << DCMIPP_P1CCGR1_GR_SHIFT |
+		  cfg->gg << DCMIPP_P1CCGR1_GG_SHIFT);
+	reg_write(vout, DCMIPP_P1CCGR2,
+		  cfg->gb << DCMIPP_P1CCGR2_GB_SHIFT |
+		  cfg->ga << DCMIPP_P1CCGR2_GA_SHIFT);
+	reg_write(vout, DCMIPP_P1CCBR1,
+		  cfg->br << DCMIPP_P1CCBR1_BR_SHIFT |
+		  cfg->bg << DCMIPP_P1CCBR1_BG_SHIFT);
+	reg_write(vout, DCMIPP_P1CCBR2,
+		  cfg->bb << DCMIPP_P1CCBR2_BB_SHIFT |
+		  cfg->ba << DCMIPP_P1CCBR2_BA_SHIFT);
+}
+
+#define DCMIPP_P1CTCR1			0x8a0
+#define DCMIPP_P1CTCR1_ENABLE		BIT(0)
+#define DCMIPP_P1CTCR_LUM_MASK		0x3f
+#define DCMIPP_P1CTCR1_LUM0_SHIFT	9
+
+#define DCMIPP_P1CTCR2			0x8a4
+#define DCMIPP_P1CTCR2_LUM4_SHIFT	1
+#define DCMIPP_P1CTCR2_LUM3_SHIFT	9
+#define DCMIPP_P1CTCR2_LUM2_SHIFT	17
+#define DCMIPP_P1CTCR2_LUM1_SHIFT	25
+
+#define DCMIPP_P1CTCR3			0x8a8
+#define DCMIPP_P1CTCR3_LUM8_SHIFT	1
+#define DCMIPP_P1CTCR3_LUM7_SHIFT	9
+#define DCMIPP_P1CTCR3_LUM6_SHIFT	17
+#define DCMIPP_P1CTCR3_LUM5_SHIFT	25
+static int dcmipp_isp_params_valid_ce(struct device *dev,
+				      const struct v4l2_isp_block_header *block)
+{
+	const struct stm32_dcmipp_params_ce *cfg =
+		container_of(block, struct stm32_dcmipp_params_ce, header);
+	int i;
+
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg))
+		return 0;
+
+	if (memchr_inv(cfg->reserved, 0, sizeof(cfg->reserved)))
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(cfg->lum); i++)
+		if (cfg->lum[i] & ~DCMIPP_P1CTCR_LUM_MASK)
+			return -EINVAL;
+
+	return 0;
+}
+
+static void
+dcmipp_isp_params_apply_ce(struct dcmipp_isp_params_device *vout,
+			   const struct stm32_dcmipp_params_ce *cfg)
+{
+	if (DCMIPP_PARAMS_IS_DISABLE(cfg)) {
+		reg_clear(vout, DCMIPP_P1CTCR1, DCMIPP_P1CTCR1_ENABLE);
+		return;
+	}
+
+	reg_write(vout, DCMIPP_P1CTCR1,
+		  dcmipp_isp_params_en(vout, DCMIPP_P1CTCR1,
+				       DCMIPP_P1CTCR1_ENABLE,
+				       cfg->header.flags) |
+		  cfg->lum[0] << DCMIPP_P1CTCR1_LUM0_SHIFT);
+	reg_write(vout, DCMIPP_P1CTCR2,
+		  cfg->lum[1] << DCMIPP_P1CTCR2_LUM1_SHIFT |
+		  cfg->lum[2] << DCMIPP_P1CTCR2_LUM2_SHIFT |
+		  cfg->lum[3] << DCMIPP_P1CTCR2_LUM3_SHIFT |
+		  cfg->lum[4] << DCMIPP_P1CTCR2_LUM4_SHIFT);
+	reg_write(vout, DCMIPP_P1CTCR3,
+		  cfg->lum[5] << DCMIPP_P1CTCR3_LUM5_SHIFT |
+		  cfg->lum[6] << DCMIPP_P1CTCR3_LUM6_SHIFT |
+		  cfg->lum[7] << DCMIPP_P1CTCR3_LUM7_SHIFT |
+		  cfg->lum[8] << DCMIPP_P1CTCR3_LUM8_SHIFT);
+}
+
+#define DCMIPP_STAT_AREA_MAX	0xfff
+static int dcmipp_isp_params_valid_stat(struct device *dev,
+					const struct v4l2_isp_block_header *block)
+{
+	const struct stm32_dcmipp_params_stat *cfg =
+		container_of(block, struct stm32_dcmipp_params_stat, header);
+	int ret;
+
+	ret = dcmipp_isp_params_valid_no_disable(dev, block);
+	if (ret)
+		return ret;
+
+	if (memchr_inv(cfg->reserved, 0, sizeof(cfg->reserved)))
+		return -EINVAL;
+
+	if (cfg->profile > STM32_DCMIPP_ISP_STAT_PROFILE_AVERAGE_POST ||
+	    cfg->avg_filter > STM32_DCMIPP_ISP_STAT_AVG_FILTER_EXCL64 ||
+	    cfg->bin_comp > STM32_DCMIPP_ISP_STAT_BIN_COMP_L)
+		return -EINVAL;
+
+	if (cfg->left > DCMIPP_STAT_AREA_MAX || cfg->top > DCMIPP_STAT_AREA_MAX ||
+	    cfg->width > DCMIPP_STAT_AREA_MAX || cfg->height > DCMIPP_STAT_AREA_MAX)
+		return -EINVAL;
+
+	/* Either the whole frame (all 0) or a valid area */
+	if (!cfg->width || !cfg->height) {
+		if (cfg->width || cfg->height || cfg->left || cfg->top)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+static void
+dcmipp_isp_params_apply_stat(struct dcmipp_isp_params_device *vout,
+			     const struct stm32_dcmipp_params_stat *cfg)
+{
+	struct dcmipp_isp_device *isp = vout->ved.dcmipp->isp;
+	struct stm32_dcmipp_params_stat *cur = &isp->stat_cfg;
+
+	/* Only flag an update if the configuration has actually changed */
+	if (cur->left == cfg->left && cur->top == cfg->top &&
+	    cur->width == cfg->width && cur->height == cfg->height &&
+	    cur->profile == cfg->profile &&
+	    cur->avg_filter == cfg->avg_filter &&
+	    cur->bin_comp == cfg->bin_comp)
+		return;
+
+	cur->left = cfg->left;
+	cur->top = cfg->top;
+	cur->width = cfg->width;
+	cur->height = cfg->height;
+	cur->profile = cfg->profile;
+	cur->avg_filter = cfg->avg_filter;
+	cur->bin_comp = cfg->bin_comp;
+	isp->stat_cfg_updated = true;
+}
+
+#define DCMIPP_PARAMS_BLOCK_INFO(type, block, validate)			\
+	[STM32_DCMIPP_PARAMS_BLOCK_TYPE_ ## type] = {			\
+		.size = sizeof(struct stm32_dcmipp_params_ ## block),	\
+		.block_validate = validate,				\
+	}
+
+static const struct v4l2_isp_params_block_type_info
+dcmipp_isp_params_blocks_info[] = {
+	DCMIPP_PARAMS_BLOCK_INFO(BPR, bpr, dcmipp_isp_params_valid_bpr),
+	DCMIPP_PARAMS_BLOCK_INFO(BLC, blc, dcmipp_isp_params_valid_blc),
+	DCMIPP_PARAMS_BLOCK_INFO(EX, ex, dcmipp_isp_params_valid_ex),
+	DCMIPP_PARAMS_BLOCK_INFO(DM, dm, dcmipp_isp_params_valid_dm),
+	DCMIPP_PARAMS_BLOCK_INFO(CC, cc, dcmipp_isp_params_valid_cc),
+	DCMIPP_PARAMS_BLOCK_INFO(CE, ce, dcmipp_isp_params_valid_ce),
+	DCMIPP_PARAMS_BLOCK_INFO(STAT, stat, dcmipp_isp_params_valid_stat),
+};
+
+static int dcmipp_isp_params_buf_prepare(struct vb2_buffer *vb)
+{
+	struct dcmipp_isp_params_device *vout = vb2_get_drv_priv(vb->vb2_queue);
+	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	struct dcmipp_buf *buf = container_of(vbuf, struct dcmipp_buf, vb);
+	struct v4l2_isp_buffer *config = vb2_plane_vaddr(vb, 0);
+	int ret;
+
+	if (!config)
+		return -EFAULT;
+
+	ret = v4l2_isp_params_validate_buffer_size(vout->dev, vb,
+						   DCMIPP_PARAMS_BUF_SIZE);
+	if (ret)
+		return ret;
+
+	/*
+	 * Work on a kernel copy of the parameters to protect against userspace
+	 * changing the buffer content once validated.
+	 */
+	memcpy(buf->config, config, vb2_get_plane_payload(vb, 0));
+
+	return v4l2_isp_params_validate_buffer(vout->dev, vb, buf->config,
+					       dcmipp_isp_params_blocks_info,
+					       ARRAY_SIZE(dcmipp_isp_params_blocks_info));
+}
+
+static void
+dcmipp_isp_params_apply(struct dcmipp_isp_params_device *vout,
+			const struct v4l2_isp_buffer *buf)
+{
+	size_t offset = 0;
+
+	/* The buffer has been fully validated in buf_prepare() */
+	while (offset < buf->data_size) {
+		const union stm32_dcmipp_params_block *block =
+			(const union stm32_dcmipp_params_block *)&buf->data[offset];
+
+		switch (block->header.type) {
+		case STM32_DCMIPP_PARAMS_BLOCK_TYPE_BPR:
+			dcmipp_isp_params_apply_bpr(vout, &block->bpr);
+			break;
+		case STM32_DCMIPP_PARAMS_BLOCK_TYPE_BLC:
+			dcmipp_isp_params_apply_blc(vout, &block->blc);
+			break;
+		case STM32_DCMIPP_PARAMS_BLOCK_TYPE_EX:
+			dcmipp_isp_params_apply_ex(vout, &block->ex);
+			break;
+		case STM32_DCMIPP_PARAMS_BLOCK_TYPE_DM:
+			dcmipp_isp_params_apply_dm(vout, &block->dm);
+			break;
+		case STM32_DCMIPP_PARAMS_BLOCK_TYPE_CC:
+			dcmipp_isp_params_apply_cc(vout, &block->cc);
+			break;
+		case STM32_DCMIPP_PARAMS_BLOCK_TYPE_CE:
+			dcmipp_isp_params_apply_ce(vout, &block->ce);
+			break;
+		case STM32_DCMIPP_PARAMS_BLOCK_TYPE_STAT:
+			dcmipp_isp_params_apply_stat(vout, &block->stat);
+			break;
+		}
+
+		offset += block->header.size;
+	}
+}
+
+static irqreturn_t dcmipp_isp_params_irq_thread(int irq, void *arg)
+{
+	struct dcmipp_isp_params_device *vout =
+			container_of(arg, struct dcmipp_isp_params_device, ved);
+	u32 cmsr2 = vout->ved.cmsr2;
+	struct dcmipp_buf *cur_buf = NULL;
+
+	/* Parameters are applied once per frame, upon VSYNC of the pipes fed by the ISP */
+	if (!(cmsr2 & vout->ved.dcmipp->isp->vsync_mask))
+		return IRQ_HANDLED;
+
+	spin_lock_irq(&vout->irqlock);
+
+	/* Get an available buffer */
+	if (list_empty(&vout->buffers))
+		goto out;
+
+	cur_buf = list_first_entry(&vout->buffers, struct dcmipp_buf, list);
+	list_del(&cur_buf->list);
+
+	/* Handle the params configuration */
+	dcmipp_isp_params_apply(vout, cur_buf->config);
+
+	/*
+	 * ISP registers being shadowed, parameters written now are taken into
+	 * account on next VSYNC, hence apply to the next frame
+	 */
+	cur_buf->vb.sequence = vout->ved.dcmipp->isp->frame_sequence + 1;
+	cur_buf->vb.vb2_buf.timestamp = ktime_get_ns();
+	vb2_buffer_done(&cur_buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
+
+out:
+	spin_unlock_irq(&vout->irqlock);
+
+	return IRQ_HANDLED;
+}
+
+/* Metadata have no format to be validated against the ISP pad */
+static int dcmipp_isp_params_link_validate(struct media_link *link)
+{
+	return 0;
+}
+
+static const struct media_entity_operations dcmipp_isp_params_entity_ops = {
+	.link_validate = dcmipp_isp_params_link_validate,
+};
+
+static const struct v4l2_file_operations dcmipp_isp_params_fops = {
+	.owner		= THIS_MODULE,
+	.open		= v4l2_fh_open,
+	.release	= vb2_fop_release,
+	.mmap           = vb2_fop_mmap,
+	.poll		= vb2_fop_poll,
+	.unlocked_ioctl = video_ioctl2,
+};
+
+struct dcmipp_ent_device *
+dcmipp_isp_params_ent_init(const char *entity_name,
+			   struct dcmipp_device *dcmipp)
+{
+	struct dcmipp_isp_params_device *vout;
+	struct device *dev = dcmipp->dev;
+	struct video_device *vdev;
+	struct vb2_queue *q;
+	int ret = 0;
+
+	/* Allocate the dcmipp_cap_device struct */
+	vout = kzalloc_obj(*vout);
+	if (!vout)
+		return ERR_PTR(-ENOMEM);
+
+	vout->ved.dcmipp = dcmipp;
+
+	/* Initialize the media entity */
+	vout->vdev.entity.name = entity_name;
+	vout->vdev.entity.function = MEDIA_ENT_F_IO_V4L;
+	vout->vdev.entity.ops = &dcmipp_isp_params_entity_ops;
+	vout->pad.flags = MEDIA_PAD_FL_SOURCE;
+	ret = media_entity_pads_init(&vout->vdev.entity, 1, &vout->pad);
+	if (ret)
+		goto err_free_vout;
+
+	/* Initialize the lock */
+	mutex_init(&vout->lock);
+
+	/* Initialize the vb2 queue */
+	q = &vout->queue;
+	q->type = V4L2_BUF_TYPE_META_OUTPUT;
+	q->io_modes = VB2_MMAP | VB2_DMABUF;
+	q->lock = &vout->lock;
+	q->drv_priv = vout;
+	q->buf_struct_size = sizeof(struct dcmipp_buf);
+	q->ops = &dcmipp_isp_params_qops;
+	q->mem_ops = &vb2_vmalloc_memops;
+	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+	q->min_queued_buffers = 1;
+	q->dev = dev;
+
+	ret = vb2_queue_init(q);
+	if (ret) {
+		dev_err(dev, "%s: vb2 queue init failed (err=%d)\n",
+			entity_name, ret);
+		goto err_entity_cleanup;
+	}
+
+	/* Initialize buffer list and its lock */
+	INIT_LIST_HEAD(&vout->buffers);
+	spin_lock_init(&vout->irqlock);
+
+	/* Fill the dcmipp_ent_device struct */
+	vout->ved.ent = &vout->vdev.entity;
+	vout->ved.handler = NULL;
+	vout->ved.thread_fn = dcmipp_isp_params_irq_thread;
+	vout->dev = dev;
+	vout->regs = dcmipp->regs;
+
+	/* Initialize the video_device struct */
+	vdev = &vout->vdev;
+	vdev->device_caps = V4L2_CAP_META_OUTPUT | V4L2_CAP_STREAMING |
+			    V4L2_CAP_IO_MC;
+	vdev->vfl_dir = VFL_DIR_TX;
+	vdev->release = dcmipp_isp_params_release;
+	vdev->fops = &dcmipp_isp_params_fops;
+	vdev->ioctl_ops = &dcmipp_isp_params_ioctl_ops;
+	vdev->lock = &vout->lock;
+	vdev->queue = q;
+	vdev->v4l2_dev = &dcmipp->v4l2_dev;
+	strscpy(vdev->name, entity_name, sizeof(vdev->name));
+	video_set_drvdata(vdev, &vout->ved);
+
+	/* Register the video_device with the v4l2 and the media framework */
+	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
+	if (ret) {
+		dev_err(dev, "%s: video register failed (err=%d)\n",
+			vout->vdev.name, ret);
+		goto err_entity_cleanup;
+	}
+
+	return &vout->ved;
+
+err_entity_cleanup:
+	media_entity_cleanup(&vout->vdev.entity);
+	mutex_destroy(&vout->lock);
+err_free_vout:
+	kfree(vout);
+
+	return ERR_PTR(ret);
+}

-- 
2.34.1

