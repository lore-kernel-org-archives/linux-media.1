Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382724;
	b=Mr5FqZZ+aD1uc1jL0zulMjkR2i2/nLh7NznRF+pGSx2iu94Jx3gV9nZRjfVjALtmGudr
	 z/ouhnmpJ/Y/5iULQD5eieovHSl0Z1oqyPxYdCeOYmCRe4mKjLmO4yOsnLERgcyN0EfWt
	 Ib0GUpwoVaX722xATcxRoU890jtxHmNKAGr9Cgp772EBtSzBncsYXy8kOKaYDqxtUK1pz
	 kViyqnByhGLhHS17iwvPsHCQd4dxkusD9H+OtPZj6MVyaq7IFxFgx/pMvZAgDuHY5YM+F
	 er++hokYO2sUuPC1EWmXMW2zS3akmh3ypwoQ0Bt7LqMVCFDPFu39sFbP2TqI7kl4yaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382724;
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
	bh=gfYee2RgSWiVA20KDr1cc4kToX/ZlV++j1yyEwJD/m0=;
	b=zAQDPh0/y/o/a+3QO0kfF1X+LC+8Dfu5mIPMba1mgBr4Jw/xkUggkL99yZM7o3MqQex7
	 MAZneso0ZJ2k4tlCZ5PVjYaVmEeWDxpCE6/pgZayShyBjmM8A321DpDFcMwLkxEHDai5W
	 N8olRJP6uijRN3WWrZ3gh2cgVnUjms82FdGIhkPdp1ZTrZ3UDlj4nNOdfJsqp9J3kDcLW
	 8bglAbmFIvEQO2uv6MC8SRQSMw20i9bYpLGlqumWxTZ4PXfWTqDYFlrvvILCH6XZP9TI7
	 lECd9WMKK3l2YmsnKdUyO3pZM2tv5mrFFtzgYwxzLr0diQJW9b3yluPivOBqhBVY12A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="QPiU/E0X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013020.outbound.protection.outlook.com [40.107.162.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698AA606A697;
	Fri,  4 Dec 2026 11:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698AA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=QPiU/E0X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qomh33u2JWpK3v0Tbo6ls7q/QkEqONyZZpi6APPrqH/ePmuz01KeK63MRabTW4mHvTGHvbh+DZoMssIn6X48FBgo9R5AqwbfmqI5QG2HJV1KE0tz7ZxectVPDGC+ZTKU2d4HjClusCLXdIc+/3MAtJtBarwh5D4CaLvcCXxQJO6dZRZuebkQfD2us5avRdhYm8fT+HZZ7UBPorcWaNV67BRWIWYWnJ+J1vLQaE2hvWwKh7cDGRHle0Rg61rc2oKWCUKKf/BSksftJsCRTuBAfx4GjfbzrZIjwf1ReiwYni1sTEQIfIN+VTwK17wDb9R11IMXLFDp48/8AzipzT5k5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gfYee2RgSWiVA20KDr1cc4kToX/ZlV++j1yyEwJD/m0=;
 b=bV2oaIls/0HBphMVdZaTJJk4/juRON80OLs+QEOw7eBTpHsGO8PR3yQQX4RGbdntjOr6RBC/G1Lz1/DjCDwgznKMNB7MKDQOB3vuI51kUPhRj/xf38DA9OMKVIDa3qcvooEFY/1boYoH9s5rpv26rbsunClYTFOt9Qoq2Ig+d0G93wus96Xjxfo4spdFwY1b52+pd7i9HtuvAMu1KxJGipmq86Wn5UkqqiECHyyWHhm1vrohs+d2wNw63XhiV/n59fOUWdbOLhtI+Jybk8yQJnK9Miag2ExUHwqS03uCdfUuUQO/lgy6fsKZh4me6zf4T0uc+I/Yk1Ndm0tR4d3XJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gfYee2RgSWiVA20KDr1cc4kToX/ZlV++j1yyEwJD/m0=;
 b=QPiU/E0XqR2kPadAmy4Ta4Znz2CQFYmLhUuGkxZFY87wYg57EVcnvUKsZzviAlUG6npltItnviJAJOuwBn2KRmOht6fW2dt2XhJ3QusZhYf88gt2gy+5VP3yMN4Ak+7LR5VDrfnTHOC1mEEKCBM3Jjco4PrV/xpK38i0Rfh+7j4DRIp3Cp+Gryv8UCbxKytri40tuthXgVBgDYuG6i9IVSmWyNH0JBnqhYwntDribsTWUE4+z7peEN6h1XRO6avLuYn/R0Pzuc1OxmjBtJizekLqsDPEUXihQoFRO9HSb/qSmA/64R4tQfbEMnBa4k6np3Tk14Jx/cfZJwFWaSJ4cw==
Received: from DU2P251CA0008.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::10)
 by VI1PR10MB8253.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:119::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 11:11:55 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::a4) by DU2P251CA0008.outlook.office365.com
 (2603:10a6:10:230::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:11:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:11:55 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:12:59 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:11:52 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 12:11:33 +0100
Subject: [PATCH 02/11] media: stm32: dcmipp: add enum to name ISP subdev
 pads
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-2-e809f8c193e6@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|VI1PR10MB8253:EE_
X-MS-Office365-Filtering-Correlation-Id: 6560f486-6d75-4f8a-c5ba-08df51f76822
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261009221727099003|261009223027099003|261009220027099003|261009223327099003|261009221227099003|261102123227099003|261022105027099003|261026140227099003|261022115727099003|261028144727099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	K0+UxCqdp6MH52TAfNsege/i8DbLQta0riQ6/FRq2LjxxMTnTnladkGmBn1D2cJ+3XRCpu9lKv+SdLZiAb0jRODAB15ZherIXklsI14ePy58mPsiIxD3esIazP04KeXOggsYgFCevc0KMkk87cmH6HYKbGR4qgmjOydEdq1p3LNAysROLBEbmyGYpDPm+bJTg+xhVppxF1oy8rUqfIXzKLx9KXnORsPG0TKEFYs4eIHuZrA9AtBy9oaV3hoyz1tQYKgPkyNNLgEJbcNTA9B7zr8enzenZyL8kuyV3IymQpLTnTddu9iUSSdPTMaJLu9+dUk8JbGpg7DhS7TXjUMbzo829XVzzxBN+U+Eh4UPA3HSlAx/NTAglGMhSSxyUjQbKyQ9m7nFA19MajmABW3lz8K27c/ms+NKVkuhV5CwK7vZY/gugyJXnt+fju8vUNKdqeXu8oM1lxRRq4kwR7tHZyMqAMWdUiq5hWfKoFXFtrcypJuuDq5mZ0YBkWA/QyAbGh3ov/YkndqHuWjVUeKYm6qOwqw2fzG6snOjG+mIQDRm5yLAP7h97o2IwEPhlNoZnqli2oXh1ClUw5O0Vg3gTtzjrrRaK6UtS2h0aX04fGnon9l5jpBoOY95TMaIdOCgZRxkVm0hhqqtxXq2EIwqwsHFPowg4vxJzby1U6YDv7F9A32CAdUvXwRu2Fytuz0IsrJeKhiMYu9/atfq238SCQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009223327099003)(261009221227099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022115727099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gjFZ45ebP0FbnggpnzFgTHloxUKWVVUJP/w2/fnWCVO85WRIGysAr/b+MPynOcZ1Y+vTfvlHp94d8/gq4zrWdm5ggsB6YKgSnyxgJMuJ54IKoRD38PA1UNdb7FQJVCmqGRUdZ3mWTOZb8BThc3x9pGfUVP++bLc4Sr6QXfBbdNMW/rZVLoZ4mJCHl/gACmdlP4q0unog/CCfLvzDLCD0T+65irax2cpof9uQo14wVer75i3dmaD9bytGLLHUGEcjKpP8v+xhJh6FS5/inABCjfvEsZaTiMMPPDXA5H4SuWbltcS6RRmtOILQjeMnucanv3kMkcZZukztpNqA2t8qy+/Nty8Pt05OiQTfF0pN3m5Wf859GTL97rlitjQ5kdxheM5YYYby4GOtff6Ck3PKxmnxdM6Wpcq9VvELOj7xIW9cztgxIRiCzZ07cXxmcLnH
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:11:55.4649
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6560f486-6d75-4f8a-c5ba-08df51f76822
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB8253

Introduce an enum dcmipp_isp_pad in order to use macros
to identify a pad instead of magic numbers.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 41 +++++++++++++---------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index 2ddb1e27c5bb..d8ce12a2cbcb 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -40,6 +40,14 @@
 #define ISP_MEDIA_BUS_SINK_FMT_DEFAULT MEDIA_BUS_FMT_RGB565_1X16
 #define ISP_MEDIA_BUS_SRC_FMT_DEFAULT MEDIA_BUS_FMT_RGB888_1X24
 
+/* enum for the isp pads */
+enum dcmipp_isp_pad {
+	DCMIPP_ISP_PAD_SINK_VIDEO,
+	DCMIPP_ISP_PAD_SOURCE_VIDEO_MAIN,
+	DCMIPP_ISP_PAD_SOURCE_VIDEO_AUX,
+	DCMIPP_ISP_PAD_MAX
+};
+
 static const struct v4l2_mbus_framefmt fmt_default = {
 	.width = DCMIPP_FMT_WIDTH_DEFAULT,
 	.height = DCMIPP_FMT_HEIGHT_DEFAULT,
@@ -137,7 +145,7 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 
 	if (IS_SINK(fmt->pad)) {
 		struct v4l2_mbus_framefmt *src_fmt =
-			v4l2_subdev_state_get_format(state, 1);
+			v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SOURCE_VIDEO_MAIN);
 		struct v4l2_rect r = {
 			.top = 0,
 			.left = 0,
@@ -146,18 +154,18 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 		};
 
 		/* Adjust SINK pad crop/compose */
-		*v4l2_subdev_state_get_crop(state, 0) = r;
-		*v4l2_subdev_state_get_compose(state, 0) = r;
+		*v4l2_subdev_state_get_crop(state, DCMIPP_ISP_PAD_SINK_VIDEO) = r;
+		*v4l2_subdev_state_get_compose(state, DCMIPP_ISP_PAD_SINK_VIDEO) = r;
 
 		/* Forward format to SRC pads */
 		*src_fmt = fmt->format;
 		src_fmt->code = dcmipp_pixelpipe_src_format(fmt->format.code);
-		*v4l2_subdev_state_get_format(state, 2) = *src_fmt;
+		*v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SOURCE_VIDEO_AUX) = *src_fmt;
 	} else {
 		struct v4l2_mbus_framefmt *sink_fmt =
-			v4l2_subdev_state_get_format(state, 0);
+			v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SINK_VIDEO);
 		struct v4l2_rect *compose =
-			v4l2_subdev_state_get_compose(state, 0);
+			v4l2_subdev_state_get_compose(state, DCMIPP_ISP_PAD_SINK_VIDEO);
 
 		fmt->format = *sink_fmt;
 		fmt->format.code = dcmipp_pixelpipe_src_format(sink_fmt->code);
@@ -166,8 +174,9 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 			fmt->format.height = compose->height;
 		}
 		/* Set to the 2nd SRC pad */
-		*v4l2_subdev_state_get_format(state, fmt->pad == 1 ? 2 : 1) =
-			fmt->format;
+		*v4l2_subdev_state_get_format(state, fmt->pad == DCMIPP_ISP_PAD_SOURCE_VIDEO_MAIN ?
+					      DCMIPP_ISP_PAD_SOURCE_VIDEO_AUX :
+					      DCMIPP_ISP_PAD_SOURCE_VIDEO_MAIN) = fmt->format;
 	}
 
 	/* Update the selected pad format */
@@ -266,7 +275,7 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 static void dcmipp_isp_config_demosaicing(struct dcmipp_isp_device *isp,
 					  struct v4l2_subdev_state *state)
 {
-	__u32 code = v4l2_subdev_state_get_format(state, 0)->code;
+	__u32 code = v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SINK_VIDEO)->code;
 	unsigned int val = 0;
 
 	/* Disable demosaicing */
@@ -298,7 +307,7 @@ static bool dcmipp_isp_is_aux_output_enabled(struct dcmipp_isp_device *isp)
 	struct media_link *link;
 
 	for_each_media_entity_data_link(isp->ved.ent, link) {
-		if (link->source != &isp->ved.pads[2])
+		if (link->source != &isp->ved.pads[DCMIPP_ISP_PAD_SOURCE_VIDEO_AUX])
 			continue;
 
 		if (!(link->flags & MEDIA_LNK_FL_ENABLED))
@@ -314,8 +323,8 @@ static bool dcmipp_isp_is_aux_output_enabled(struct dcmipp_isp_device *isp)
 static void dcmipp_isp_config_decimation(struct dcmipp_isp_device *isp,
 					 struct v4l2_subdev_state *state)
 {
-	struct v4l2_rect *crop = v4l2_subdev_state_get_crop(state, 0);
-	struct v4l2_rect *compose = v4l2_subdev_state_get_compose(state, 0);
+	struct v4l2_rect *crop = v4l2_subdev_state_get_crop(state, DCMIPP_ISP_PAD_SINK_VIDEO);
+	struct v4l2_rect *compose = v4l2_subdev_state_get_compose(state, DCMIPP_ISP_PAD_SINK_VIDEO);
 	u32 decr;
 
 	decr = (fls(crop->width / compose->width) - 1) << DCMIPP_P1DECR_HDEC_SHIFT |
@@ -331,7 +340,7 @@ static int dcmipp_isp_enable_streams(struct v4l2_subdev *sd,
 				     u32 pad, u64 streams_mask)
 {
 	struct dcmipp_isp_device *isp = v4l2_get_subdevdata(sd);
-	struct v4l2_rect *crop = v4l2_subdev_state_get_crop(state, 0);
+	struct v4l2_rect *crop = v4l2_subdev_state_get_crop(state, DCMIPP_ISP_PAD_SINK_VIDEO);
 	struct v4l2_subdev *s_subdev;
 	struct media_pad *s_pad;
 	int ret;
@@ -341,7 +350,7 @@ static int dcmipp_isp_enable_streams(struct v4l2_subdev *sd,
 		return 0;
 
 	/* Get source subdev */
-	s_pad = media_pad_remote_pad_first(&sd->entity.pads[0]);
+	s_pad = media_pad_remote_pad_first(&sd->entity.pads[DCMIPP_ISP_PAD_SINK_VIDEO]);
 	if (!s_pad || !is_media_entity_v4l2_subdev(s_pad->entity))
 		return -EINVAL;
 	s_subdev = media_entity_to_v4l2_subdev(s_pad->entity);
@@ -353,7 +362,7 @@ static int dcmipp_isp_enable_streams(struct v4l2_subdev *sd,
 		reg_set(isp, DCMIPP_P1FSCR, DCMIPP_P1FSCR_PIPEDIFF);
 
 	/* Configure Statistic Removal */
-	crop = v4l2_subdev_state_get_crop(state, 0);
+	crop = v4l2_subdev_state_get_crop(state, DCMIPP_ISP_PAD_SINK_VIDEO);
 	reg_write(isp, DCMIPP_P1SRCR,
 		  ((crop->top << DCMIPP_P1SRCR_FIRSTLINEDEL_SHIFT) |
 		   (crop->height << DCMIPP_P1SRCR_LASTLINE_SHIFT) |
@@ -389,7 +398,7 @@ static int dcmipp_isp_disable_streams(struct v4l2_subdev *sd,
 		return 0;
 
 	/* Get source subdev */
-	s_pad = media_pad_remote_pad_first(&sd->entity.pads[0]);
+	s_pad = media_pad_remote_pad_first(&sd->entity.pads[DCMIPP_ISP_PAD_SINK_VIDEO]);
 	if (!s_pad || !is_media_entity_v4l2_subdev(s_pad->entity))
 		return -EINVAL;
 	s_subdev = media_entity_to_v4l2_subdev(s_pad->entity);

-- 
2.34.1

