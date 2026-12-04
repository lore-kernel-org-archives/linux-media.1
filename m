Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391843;
	b=2ByXvKui0p8Jwzbbi0VF6XNVxipI3ieNxBM0WNh9ci/3BrQawS1QPYPKVhMEbQC/y0v3
	 ZEQ+vC8h5LB2Aeg6zRUI63H3IuYyCLdQXVfTQQVyz6/ify3tohbo90DBebf0ULe3Ct33P
	 aGySWGbVch6VawMbMrZ1NW9ezetEHjkcr+jKG3nf3boiRGDP2+PB12OegxsQ7JVVslPNl
	 4XPuu1rED0NwXj5FsS3MfPe03LlrkkiNPoFCndUVQnWI+9JYvXXfM/3oGRVvyYq3WjoWu
	 WhvhB0suyeqgiriN9JtIMS89VvvVZE3MAu/n8YFmApRNM/qotMAC3Xk/3HV8WJ40/mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391843;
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
	bh=+CNVSAgddezJHjA1vFK/TwODoJQ8O9TW2BMfBvUDJjc=;
	b=M6QLrAnmTaiJeg9X555VSDTwLaQ6i8i9+nXPT7/DpPFNTL/AcYwGeAb5z7d7dGlRJr4w
	 quHvIrh3/3anoGiIsYJfw9Mkmh55frwsdrupz5exQNY1s7d1HUDdf+8n2SArNg9GawfVe
	 p5WgPvFi8Ms/JGWIzZDmlSSZ3Bi28XMxw8qgVTlLJ5k95yA49NZWJWdOWPlXfPWtB6TtL
	 ZibBo2alnvTjeBA6YuP5p8t42gB9FkPyWfRX3RXail9HMcKM+vLYp99XTpF38Wm2wuxHZ
	 q6xTY3QYh3qOg4wzzNHOIdNG9t0Gq4KMyv5WJx0IsoANEQmBq7lDxHrg/gizWpXJvkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UB7DprKy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.20
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011020.outbound.protection.outlook.com [52.101.70.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D48606A33D;
	Fri,  4 Dec 2026 13:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D48606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UB7DprKy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CUSwOJ9/YUBqgXPvku2VUqLrlwCgtK1eRJsnbE67A6L+SIxiLNYsH+vb60GQeb73+In1AyPGFxKb8rextZq+KKFKksmRUvVNg+uqxTC0sPGVXs2ec1DY3iBlBTuK/HmnXBQLOksQGksrKTyD7xmc5U6JIocSk6rjsdK4GLwoWRQrkuk3Vlzdq1AITOzWiCwg0HqBNarHHNvPv/oFndbR31DhooyRux8VgIvYPVzW0J/kZ/kjRvjrAAsmJKeBKTcesp3u7UEwZ0zLw/qVMiIZs8bqGQ7Ky3s+q9y2sScF8VdwVjO4kll7romYQGqhEkbI+7L00PXm0QVMpaFVOHLKDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+CNVSAgddezJHjA1vFK/TwODoJQ8O9TW2BMfBvUDJjc=;
 b=wHhGSdtAvduAM7ieM2FqnoTMWFEX2nb/N/7dSXXFM5e/Iij5gE0iE6NDuRDU9evjOKSF3WyKcfQZ8xtrLMynGO5G27zZD97Q2ZnxbslahkLp+qgBDJHVhnDRr76fRY/UVlBBEESSIHXOkKtFTL6ndhxRoCQhqBZwUkFjV13JIwwj67wb707keEX5MrjqNghVRJEdW4LvnCHaUHteWZv4PnQMtJvPEyYBx7Qe7VnDRo/jdm6E/mDe52yuB1CCTD3cUZFjZ0vFRjHYHxusYgcl3/zXP3c+3NICdzl3S1Hvc71TQ1hlYEx0ww8Qf/4f9i9i+FwyHXhkGdYFp7hveeSC2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+CNVSAgddezJHjA1vFK/TwODoJQ8O9TW2BMfBvUDJjc=;
 b=UB7DprKyOL7kOoTAIDe7cIoXxqrR7N2AvKIrj58uvURll8BD8sPBux+yoaRz7XfVzsI3REEBjg1ioiDKq7u73CRlQMl1TIoXcwT2xWdt07CVJSc8zT1fqw5sXMDbhNVbv/0Xg7tY59sY566wtQsQAjCpxmjnYvYPUpp3VzX8c0yTRFFVbjUtIbrHjBYuc2GFr94h0pmvMHx2C/Cq9o3mvclCc4/owMICWhEGcvRBf8M2H+QDEz29fn9/8qH370dSJnu478yh0QJg2uWUyQHt8MI8MWjXbVow2AsvJyrN3p9wSgM/G4eVR8aWZc+Whd1Bb3rlg2lJTe1Ouzhvw4tSZA==
Received: from PR1P264CA0148.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:346::17)
 by GVXPR10MB208125.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:3a3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Fri, 4 Dec 2026
 13:43:58 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:346:cafe::8e) by PR1P264CA0148.outlook.office365.com
 (2603:10a6:102:346::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:43:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:43:58 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:01 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:53 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:48 +0100
Subject: [PATCH v2 06/11] media: uapi: add STM32 DCMIPP ISP META formats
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-6-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|GVXPR10MB208125:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c2d329a-1b66-410d-8535-08df520ca59f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	EjLkMOBbqfFccmXxJgEEFdIEL9UshchQNODOOYJUb5M81zZMFwKJbxNZ6YfB6QoJoiiGjkphLFFKAysgx8omKWYWOhQTlleud0+FF0ZXCO+pIqd8Rl13CRbP1qn5kUsnCUojoXoqZVW7Z/+Ij+oSKUbTEzKWI0F2WtHEWheF41mBsSd4pOkSy5LC2X296dvHUc+yNYUPECBcNiRdpBYwM/XWDOR+/GKiP7alBDRNaojyu+VjgH5c7tTqYix2W3sKQV1GYWjgiQ4Z5BKi0ajHcVtBvrpjXl3plc9i0P+73KQuInR4RLIeKq1SeqwfejUgu/WO2hCcHIRLaZD1QINXzz94GyOb8x9SMkGZ4EIX2yAihCuOy2ldfWOu7z7ZIX6LwQcLpD9sdVRFib6xN0VdSz1YRMAorGXSC/UkmPduVjeV1JyBSPYaDKZfftAktg3fORPYCwKX5iwZaNaucO4ANyNQxbEjMFAmCpVAks0J7j882hC5aFP720zznJkv+KyUP3QhK2N75H7XqlHMmK/iBi6hOQYdZul+jkJTf9iLV2F+9ZBvlHa7nzjA6sUYW7LCE3akEOORuF1QNPJ+XeyNcEkHFXtSGV2q6m7L9N8xAasSFWRTYaeQI7yej4OK4VuLDb9mvrNCwOHl2Q4B+TrxzTtMOdn/Xtapor0eZ/c7fCEiW/P6bMcdJnGWgeZZsOO0PbZbEiqWcNaSUqC7acrJrg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	x2GlRcsP2l6+W4yhb41FQkYnnLM16q0McDQNQ6Msct/NKiICnafqYA+vmoB6Oz7rJHjaoHDPWW46RqneY5GZtm33u2ha3clxs7w7tbOHLfmSaOFFCKZykHMULfyIQx0hdG2OxaFD9LB8kQ8l86xhccMIclqKqBHCJFW43o1PDhuH7bOL3HFSJz2YFqHOiyZ844UhR6urt6t2f1Il7kAszhcLIu8S3g3J0VxWqxd9Uo4Kf2iRucxxtOTitNjJ/5bhcNcOeRNJTEVmeCdTabAY9I3vo4PI9t7KcrayVbGeQcMgTl70qBPNXTUSlMq+Qw+3UrKHnYAYLSzQd1ZgxY2PABrgnNgrgpaeLdEQTGB77D8joocrjDeSH4GE39t26MVRts4uk2JVPy16fKbzW2Aml73MRJ+8E4eivHnV234mcwtzzWtj7Rtm012OTNLXyhbI
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:43:58.1331
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c2d329a-1b66-410d-8535-08df520ca59f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB208125

Add uAPI for STM32 DCMIPP ISP META formats (parameters / statistics)
  V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS
  V4L2_META_FMT_ST_DCMIPP_ISP_STAT

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../userspace-api/media/v4l/meta-formats.rst       |  1 +
 .../userspace-api/media/v4l/metafmt-st-dcmipp.rst  | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 drivers/media/v4l2-core/v4l2-ioctl.c               |  2 +
 include/uapi/linux/videodev2.h                     |  4 ++
 5 files changed, 82 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/meta-formats.rst b/Documentation/userspace-api/media/v4l/meta-formats.rst
index b5455229837e..19f9016076b4 100644
--- a/Documentation/userspace-api/media/v4l/meta-formats.rst
+++ b/Documentation/userspace-api/media/v4l/meta-formats.rst
@@ -22,6 +22,7 @@ These formats are used for the :ref:`metadata` interface only.
     metafmt-pisp-fe
     metafmt-rkisp1
     metafmt-rppx1
+    metafmt-st-dcmipp
     metafmt-uvc
     metafmt-uvc-msxu-1-5
     metafmt-vivid
diff --git a/Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst b/Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst
new file mode 100644
index 000000000000..5e4157cacf76
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst
@@ -0,0 +1,74 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _v4l2-meta-fmt-st-dcmipp-isp-params:
+.. _v4l2-meta-fmt-st-dcmipp-isp-stat:
+
+*****************************************************************************************
+V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS ('STIP'), V4L2_META_FMT_ST_DCMIPP_ISP_STAT ('STIS')
+*****************************************************************************************
+
+Configuration Parameters
+========================
+
+The configuration parameters of the STM32 DCMIPP ISP are passed to the
+``dcmipp_main_isp_params_output`` metadata output video device, using the
+:c:type:`v4l2_meta_format` interface. Userspace must populate the type member
+with a value from :c:type:`stm32_dcmipp_params_block_type`.
+
+Parameters are applied once per frame and take effect on the frame following
+the one for which the buffer is returned (see the buffer sequence number).
+
+.. code-block:: c
+
+	struct v4l2_isp_buffer *params = (struct v4l2_isp_buffer *)buffer;
+	struct stm32_dcmipp_params_blc *blc;
+
+	params->version = V4L2_ISP_VERSION_V1;
+	params->data_size = 0;
+
+	blc = (struct stm32_dcmipp_params_blc *)params->data;
+	blc->header.type = STM32_DCMIPP_PARAMS_BLOCK_TYPE_BLC;
+	blc->header.flags = V4L2_ISP_PARAMS_FL_BLOCK_ENABLE;
+	blc->header.size = sizeof(*blc);
+	blc->blc_r = 16;
+	blc->blc_g = 16;
+	blc->blc_b = 16;
+
+	params->data_size += sizeof(*blc);
+
+Statistics
+==========
+
+The statistics are captured from the ``dcmipp_main_isp_stat_capture`` metadata
+capture video node using the :c:type:`v4l2_meta_format` interface.
+Blocks present within the metadata can be identified via the value
+:c:type:`stm32_dcmipp_stats_block_type`.  Which blocks are present depends on the
+statistics profile selected through the ``STM32_DCMIPP_PARAMS_BLOCK_TYPE_STAT``
+parameters block.
+
+.. code-block:: c
+
+	const struct v4l2_isp_buffer *stats = (struct v4l2_isp_buffer *)buf;
+	size_t offset = 0;
+
+	while (offset < stats->data_size) {
+		const union stm32_dcmipp_stats_block *block =
+			(const void *)(stats->data + offset);
+
+		offset += block->header.size;
+
+		switch (block->header.type) {
+		case STM32_DCMIPP_STATS_BLOCK_TYPE_PRE:
+		case STM32_DCMIPP_STATS_BLOCK_TYPE_POST:
+			/* block->avr_bins */
+			break;
+		case STM32_DCMIPP_STATS_BLOCK_TYPE_BPR:
+			/* block->bpr */
+			break;
+		}
+	}
+
+STM32 DCMIPP uAPI data types
+============================
+
+.. kernel-doc:: include/uapi/linux/media/st/dcmipp_config.h
diff --git a/MAINTAINERS b/MAINTAINERS
index cbf3d071801e..f98287fb0843 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16951,6 +16951,7 @@ S:	Supported
 T:	git git://linuxtv.org/media.git
 F:	Documentation/devicetree/bindings/media/st,stm32-dcmi.yaml
 F:	Documentation/devicetree/bindings/media/st,stm32-dcmipp.yaml
+F:	Documentation/userspace-api/media/v4l/metafmt-st-dcmipp.rst
 F:	drivers/media/platform/st/stm32/stm32-dcmi.c
 F:	drivers/media/platform/st/stm32/stm32-dcmipp/*
 F:	include/uapi/linux/media/st/dcmipp_config.h
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index 17ba1ae70735..479c58906a22 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1473,6 +1473,8 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_META_FMT_MALI_C55_STATS:	descr = "ARM Mali-C55 ISP 3A Statistics"; break;
 	case V4L2_META_FMT_RPPX1_PARAMS:	descr = "Dreamchip RPP-X1 ISP Parameters"; break;
 	case V4L2_META_FMT_RPPX1_STATS:	descr = "Dreamchip RPP-X1 ISP Statistics"; break;
+	case V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS: descr = "STM32 DCMIPP ISP Parameters"; break;
+	case V4L2_META_FMT_ST_DCMIPP_ISP_STAT:	descr = "STM32 DCMIPP ISP Statistics"; break;
 	case V4L2_PIX_FMT_NV12_8L128:	descr = "NV12 (8x128 Linear)"; break;
 	case V4L2_PIX_FMT_NV12M_8L128:	descr = "NV12M (8x128 Linear)"; break;
 	case V4L2_PIX_FMT_NV12_10BE_8L128:	descr = "10-bit NV12 (8x128 Linear, BE)"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5373dba640fa..61af3fe86f8b 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -893,6 +893,10 @@ struct v4l2_pix_format {
 #define V4L2_META_FMT_RPPX1_PARAMS	v4l2_fourcc('D', 'R', '1', 'P') /* Dreamchip RPP-X1 Parameters */
 #define V4L2_META_FMT_RPPX1_STATS	v4l2_fourcc('D', 'R', '1', 'S') /* Dreamchip RPP-X1 Statistics */
 
+/* Vendor specific - used for STM32_DCMIPP camera sub-system */
+#define V4L2_META_FMT_ST_DCMIPP_ISP_PARAMS	v4l2_fourcc('S', 'T', 'I', 'P') /* STM32 DCMIPP ISP Parameters */
+#define V4L2_META_FMT_ST_DCMIPP_ISP_STAT	v4l2_fourcc('S', 'T', 'I', 'S') /* STM32 DCMIPP ISP Statistics */
+
 #ifdef __KERNEL__
 /*
  * Line-based metadata formats. Remember to update v4l_fill_fmtdesc() when

-- 
2.34.1

