Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391861;
	b=0Jk1clAfcm8dOyBYnA4/aFOVkaVTWrkEm4Spqj2jzTTCbX8rtkMUzJpm1dcojCMOFvkO
	 LUnvWT1bmz0jDqEQ8jkjfouOqJMsf2Cv5Hh0Za50LO5QnVGdlMPKGJQ611hPPgfaxbKKm
	 y4yqlZWwC5NXs2+VIm3a4Gzq5n9AF2myjBQjBBSozCLDyrBrNkkFbwKE18IX2P8ofWbE/
	 3FS6AooL6vA6DZQ2Y+ecsq2LeOPi20YqOGK9MNNLOh/ShmZs3P4Gn7kTTXpBc+1wPA85f
	 ojMh5+0ChoLQn7XOqNnMBe1WalbYE4EyLt2leLWr/Zfm1lU+Vec+FqYGkU1P6OWETZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391861;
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
	bh=Tc5U3mEdcgvst48seaiwXkY34i6dOfE9L+Hh0jvRoIg=;
	b=cnMyEmUUayql/4p49gHyRZQituaLPGsk8Hc3Pv+5EEPESqh1vPLQcNqWZafUi7VUN/BK
	 DPlHHGxa3SF4hf5Y29znyWjEnn3loNdbH7bS5x6mCt6HAedbZQKYQZZkk+aAgEc0zUQyS
	 YRKmW52VH/i5KNo0xmXOura0FRTtPDK25LFpdLr2BgrD8raof1rnsUBsRGndcAPnpneWV
	 2UR0PDkbsGqSa7RVP/ulQZuw6EU+QTagWAQwAnQCqeND8Na6vtQf1ozID4uc+EXCGKVK8
	 nTAuwtr8XFDhT/4J+OJ/dGXJMkaV231ImoVIU0eaANACx1xJrO7IPBeOBAWkHHqSQSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eyN+F+yT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011047.outbound.protection.outlook.com [52.101.70.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BFA606A33C;
	Fri,  4 Dec 2026 13:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04BFA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eyN+F+yT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KcyZ3ifKj1Gw48z3oO3VvAq9iP5lFnfHkhX1GFj5Fj39DV7zKJjnJDGOfkXp8xWBdnBmpropRGzsBQuwNIF1afbvSKXVxH7zSTG8EbUKUgdZchJxGYPyeCC6kTJvupVtykBpMfMlff8rJpg96M3ppK1VhU0YJ0/BABgqzNgEpTA5q2/moZNFWLKWtoFZT5GJjJuKcq8+okaV74j3sQykAKkdHxs7VPbmno73UOcv1leCQHzI22Yh6sjjmQMhjj/eUQkpxixKbzsKH43EOIv1xfBOTqLayPeVddbC5e0YVMajusyuk6s/C82Kr2HkUai/3WHOuyoG+Vi0Ojvo4qWhbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tc5U3mEdcgvst48seaiwXkY34i6dOfE9L+Hh0jvRoIg=;
 b=vVCbwXlLCA52ShVT5AwR215U/np3h2isUokLMF0qhaKPYGlkRpsWypb5KqY3Zm9Wdwzm5/b143oEj9DJZl41i3NWcVFGavpM+KY+BIkL0Dqx8CmsyzFvlB/ahw5d3vnOgKUJadDz7kXvmz7O8dT92cgc/JcnS9WPKVKKI4Yw6F00647/YU6NLxLwBpoXvzvVDhnvMJxICbC0jgQnWARIZ1RdWvjskuX9EEIysOhBmgukyK3LDkW/Vo9W3cDmcWN5QXucGABxu2pwOO/V9vcedFLx9LBt3bIbey9eGOC6+TBzKo1m2MILjIZZLH66v6yU2KZeI59LXmIgi88BD74rCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tc5U3mEdcgvst48seaiwXkY34i6dOfE9L+Hh0jvRoIg=;
 b=eyN+F+yTZkKKnyiSs5W+0Pt3YWmmKXOxl/HyJjtNj++wukY6QO+VEakd9KvLpFaWYHmhH4aOPcdYGVwe0zexFIKsPexmnM7Xe3162hJcGjtA5PfXWOgESa5l59du+LI4yqntv+eVUzCEsTqUkDYIy/hLCrFrkyIW1xqgXPI6T4R6EK5/CHZQ9fp9yiN/RBaIZd6VSFOYCPsIHYIN1/0G/sKaDGXx0irEWv4pI4EZhlB3mYVR2MJmOTr0XjXpkMPU/BNoOIYN8t1xwCXHTJ+3XDlAHlL4qU0HtVD6RPl8uLCOx8NsKMudpOqFml3yrf+Gn5XBun1lhrLRFKfZTItrSg==
Received: from DU2PR04CA0071.eurprd04.prod.outlook.com (2603:10a6:10:232::16)
 by PRAPR10MB5400.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:294::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 13:44:15 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:232:cafe::22) by DU2PR04CA0071.outlook.office365.com
 (2603:10a6:10:232::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:44:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:44:15 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:12 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:51 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:45 +0100
Subject: [PATCH v2 03/11] media: stm32: dcmipp: isp: keep a frame sequence
 counter at isp level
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-3-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|PRAPR10MB5400:EE_
X-MS-Office365-Filtering-Correlation-Id: 2837c52c-bee4-41c8-07a9-08df520cb00a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261009221227099003|261102130727099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	2FFHt5C0YD8ewnNkRGrQPqNgVPuXqTRuCI5LoJ04MHJj8OBXvPgmQNuA/M+7aV/75Pp+/K3DHlw/iUksahjvh79ffLNYdTJMPeP9kTZ+EjxAADq2b7KgCJao+OsoyOne9gfXrTIWZlq51IV9cTLAaEc5uCpTfQJVTxcqtWroWSd5zhAqvsDSGXSE89fQRaIfnkw9qiluYSbdC0juGr8FtTcSO0A7+A0tQGwrvunP9wfuBkxRbh0EnFtrtnbTsUqFQOuqNZ9NnnyCXmj6flCyCAAxdzpGXZzMeoaphz/hexRGDVBB3bFnIOHSD5gOHrj3X/QpKIi+tFB0SBQ9iolhad6Jq9Lu7M2wMECcYtJRw0jt4QPeZFxsk5AKgzdPvYNiPwqYsAr8HQw1rM9JRL9iBRobZtyLRlbDv30mSCjSi17zF6XyaGfEHyqqnY7wJcURGZXL+KGOCnyiZ1wovTcrYnPB82shBWzjcvSql3gAFeqOFj96E9gaseG4reskZ519re4PLxAvWkib+u9ANVQ5ZAQlTMtCwh3l4ziQ0DpnG9VKf5eVzLbcyiM9Wa/ij2FtfgKsKtnKZ7RxCykfbjCi6KjpUhQ27prIFIcCDBD42T+wqUUGgOIpi3hRmnRGzIAWqUFQDp2WoxRJOBguFrKk/S8wMuT7kE6Ow/BtqLXkSP/Jad7otnVvhDTMeAIER91nGTELPQxgF5nN76GFgi8wXA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102130727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4EfDFnrl10cFp2TQl1ijskyk9SJ44FyQF4oW56yEYbELMIPwRWtXpDygWyZc5axBWnP6oePoTR7G0dur4bFaIEhK2GJq827JPazarXiLgmbO+xWJep9LcvdNDcnmTjky8sojtZgB/+Pu6jc1XCFwCe8YDQL3P9uHvsaKVcT2a+GpvhWLpPzKPFDqTj2xwxxUldec5Um+ClPoFNbi6gBTI/m2SAsJy3ccaxnADTDLswM7uCXjYTkY26rvcRIVq/QHbu6ZNBgGCeB+NAAKRz9I2s/Moqx3/Aqq0Es1/DORgmI4CWBGlRqlhBSXbwvsEUvG8ofsUfP479SIvih/aYNQRwgkdwqV7nauxyrt1nSSL46c14c5ezvZIOR9KhTQ66fjrbOC0QqN+hZ/aC8KC8NanYHtXpXZi//vlgkaJBea3ObESHuEqak/aSH3NhKn6AxD
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:15.5200
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2837c52c-bee4-41c8-07a9-08df520cb00a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAPR10MB5400

In preparation of the introduction of ISP statistics and control,
add frame counting at the ISP subdev level so that this becomes the
reference for pipe1 (and pipe2 when fed from the ISP) as well as
ISP statistics and parameter video devices.

Export the helper dcmipp_isp_is_aux_output_enabled so that other
entities can query whether the ISP feeds the aux pipe.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../platform/st/stm32/stm32-dcmipp/dcmipp-common.h |  5 ++++
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 31 +++++++++++++++++++---
 2 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index aa32b64acf52..442d4c90e591 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -264,6 +264,10 @@ struct dcmipp_isp_device {
 	struct device *dev;
 
 	void __iomem *regs;
+
+	u32 frame_sequence;
+
+	u32 vsync_mask;
 };
 
 struct dcmipp_pixelproc_device {
@@ -396,6 +400,7 @@ void dcmipp_capture_ent_release(struct dcmipp_ent_device *ved);
 struct dcmipp_ent_device *dcmipp_isp_ent_init(const char *entity_name,
 					      struct dcmipp_device *dcmipp);
 void dcmipp_isp_ent_release(struct dcmipp_ent_device *ved);
+bool dcmipp_isp_is_aux_output_enabled(struct dcmipp_isp_device *isp);
 struct dcmipp_ent_device *
 dcmipp_pixelproc_ent_init(const char *entity_name,
 			  struct dcmipp_device *dcmipp);
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index d8ce12a2cbcb..dfa3e27a02ee 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -37,6 +37,9 @@
 #define DCMIPP_P1DMCR_TYPE_GBRG		0x2
 #define DCMIPP_P1DMCR_TYPE_BGGR		0x3
 
+#define DCMIPP_CMSR2_P1VSYNCF	BIT(18)
+#define DCMIPP_CMSR2_P2VSYNCF	BIT(26)
+
 #define ISP_MEDIA_BUS_SINK_FMT_DEFAULT MEDIA_BUS_FMT_RGB565_1X16
 #define ISP_MEDIA_BUS_SRC_FMT_DEFAULT MEDIA_BUS_FMT_RGB888_1X24
 
@@ -302,7 +305,7 @@ static void dcmipp_isp_config_demosaicing(struct dcmipp_isp_device *isp,
 	reg_set(isp, DCMIPP_P1DMCR, val);
 }
 
-static bool dcmipp_isp_is_aux_output_enabled(struct dcmipp_isp_device *isp)
+bool dcmipp_isp_is_aux_output_enabled(struct dcmipp_isp_device *isp)
 {
 	struct media_link *link;
 
@@ -356,10 +359,13 @@ static int dcmipp_isp_enable_streams(struct v4l2_subdev *sd,
 	s_subdev = media_entity_to_v4l2_subdev(s_pad->entity);
 
 	/* Check if link between ISP & Pipe2 postproc is enabled */
-	if (dcmipp_isp_is_aux_output_enabled(isp))
+	isp->vsync_mask = DCMIPP_CMSR2_P1VSYNCF;
+	if (dcmipp_isp_is_aux_output_enabled(isp)) {
 		reg_clear(isp, DCMIPP_P1FSCR, DCMIPP_P1FSCR_PIPEDIFF);
-	else
+		isp->vsync_mask |= DCMIPP_CMSR2_P2VSYNCF;
+	} else {
 		reg_set(isp, DCMIPP_P1FSCR, DCMIPP_P1FSCR_PIPEDIFF);
+	}
 
 	/* Configure Statistic Removal */
 	crop = v4l2_subdev_state_get_crop(state, DCMIPP_ISP_PAD_SINK_VIDEO);
@@ -374,6 +380,9 @@ static int dcmipp_isp_enable_streams(struct v4l2_subdev *sd,
 	/* Configure Demosaicing */
 	dcmipp_isp_config_demosaicing(isp, state);
 
+	/* First VSYNC will increment the counter, making first frame 0 */
+	isp->frame_sequence = U32_MAX;
+
 	ret = v4l2_subdev_enable_streams(s_subdev, s_pad->index, BIT_ULL(0));
 	if (ret < 0) {
 		dev_err(isp->dev,
@@ -459,6 +468,20 @@ void dcmipp_isp_ent_release(struct dcmipp_ent_device *ved)
 	dcmipp_ent_sd_unregister(ved, &isp->sd);
 }
 
+static irqreturn_t dcmipp_isp_irq_callback(int irq, void *arg)
+{
+	struct dcmipp_isp_device *isp =
+			container_of(arg, struct dcmipp_isp_device, ved);
+
+	if (!v4l2_subdev_is_streaming(&isp->sd) ||
+	    !(isp->ved.cmsr2 & isp->vsync_mask))
+		return IRQ_HANDLED;
+
+	isp->frame_sequence++;
+
+	return IRQ_HANDLED;
+}
+
 struct dcmipp_ent_device *dcmipp_isp_ent_init(const char *entity_name,
 					      struct dcmipp_device *dcmipp)
 {
@@ -482,7 +505,7 @@ struct dcmipp_ent_device *dcmipp_isp_ent_init(const char *entity_name,
 				     MEDIA_ENT_F_PROC_VIDEO_PIXEL_FORMATTER,
 				     ARRAY_SIZE(pads_flag), pads_flag,
 				     &dcmipp_isp_int_ops, &dcmipp_isp_ops,
-				     NULL, NULL);
+				     dcmipp_isp_irq_callback, NULL);
 	if (ret) {
 		kfree(isp);
 		return ERR_PTR(ret);

-- 
2.34.1

