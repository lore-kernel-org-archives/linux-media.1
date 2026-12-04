Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391840;
	b=AbKwvPIBh0RiglUCRp4z8sUQVZLzL+KahRgl4RhQYL3w4k9qPEh9quCit4wx/d1IUvBD
	 RcCY60pxLHpDimifjt9PXWmyhmDzPavMF3h+h/Z8Aw3KM3mGrOe+KPdfbVlyBQQy9f/jA
	 j2uFENB8yhw6mTWI5ihC83tKKA+zTQsVn5KVyntxOahn7vuZW5LcaQ2uyw/ATvnpsS4ix
	 j+h4P3Thk/QJhfL7zhgDr/+Vg1flC08rd2CPT3D4weSXAuwEc/8a/WapeXAOwxjCFQpXu
	 mb1uOePhibU3NMm/djCGtHoXLNOZcvFCGidxKmpB2XSxiCaiGKcUXbGCOGBDYzbRgTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391840;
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
	b=e9rE9I4xyco96qB9y556m0sAjuLybvXtSaQZcCqi2wZ07CeoO8Zadyiw+tlSbkBFW2+6
	 dm2WcUnCGvAKG3OGHcfPTti6/YEQYKtTVW/MCfUQGwWvhfO0XOffZtsmv22QnuOa/KKiL
	 GfPOZB6LEd9sMpBPjFzhgJolI8PlIv7QBmE5a47VkK9fj/ADzkHRH3AL1oAYgIIpny2Ge
	 jBIqFTzCPmKnOxYi97SSxFZ4HOTYn9PNvjAh0D1+f3ezshXpZuLyBtEnCd2JoPJLjj4cv
	 wckW4dqO+LDljy8PNqki2SV5rq/iLmq/Gzy/UF2PJsXedMGB2P0MuZVPWgSLxHYsdkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Tl+8Gfq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.37
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011037.outbound.protection.outlook.com [52.101.65.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179F8606A339;
	Fri,  4 Dec 2026 13:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179F8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Tl+8Gfq3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K7vCWk6euoHDKYI4tOUREC+fHRA+zBCe+GzVqA4GguwaE4Dpd6t1LD/eGoZMQ4aXp4+mUCcmiBSFzXYjXiU31I/RH04ZENbv0tt9HT/ZiVtzAImblPH8vfRDXhm9m7P6DT16rjQTCVRVLGm2jLJyfAZAyxGdQb1D00tT44A9s3kglrTGQV5Wjo2ETedKXZ+5fDHRXeBDTmFZJLkVUtXVPI7XyQqoWYMsFWfPLXfgi67X0CaGO+wwCsd7MxzES4hrv3laQOt9WN07TUx4k3CeWudxfteRT5cHQ/vZFM9u9VENB538dvec+lvwKvh/PNUvQ9yH5MxvmUz7cThqSRU9JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gfYee2RgSWiVA20KDr1cc4kToX/ZlV++j1yyEwJD/m0=;
 b=gdb/SjRSZPmnALZZvyoRqBr58iUud9ideSN/5NhkoH3u2yFe867cmy8FRZtMjVsrbaEFTDZnZm4DiQpBbCG6NLlZxFCjZ4YON+sMj/yFM22bykC+A0nL/xfMcR9aoztLrymZCBxe+/4jB8LvQe33WWj0plBOuqyk6Dn1IMxg8wf+p6yV1IpEEJsSslcLbAupMnWtW1WXpOBWE2cggOi0cosVWxJ4IsToU1nAw0PB4S1JG2f5sIvgsORhN4RlPsQ3iSnKgqqbFV2ti4ukzCx30/rg+zok9O4uSbLOzhbo2sDSS4gbQ0pfrGm2u0j18gD7eTytzIV2GJq7bVLK8sHT2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gfYee2RgSWiVA20KDr1cc4kToX/ZlV++j1yyEwJD/m0=;
 b=Tl+8Gfq3Ae0lQXoeLrSUD353HCQOYU0TB0lkEhBctnJ+e2B+3n6TjzOiW8V3BuMO/SpTKGFDUtgJoMBrw1Y7D2USEgsFrJGeHHk9ASp1jlBeXDQ/IhlKxlwQmScVu2dAxOd0d9EtglDUuxAH+SWbrUFl74pbrY9tFN/1FBUfnNpiUc4pKtXBFLv+CjLaM2/CjFh5N401Ji9QVYKcZt9X7SgEzcq2GSEYEctELREcd+NaAfREd7pAT1O0WP2F6SyUvR9oy5moLP4toBQVSkdJA/JxfL1375W7ppCSS/yp0B7VvBd4Zc705VUFQQGqkNJY3/WCgLzkS3uIZbadfVUhOQ==
Received: from PR1P264CA0143.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:346::6)
 by GV1PR10MB6146.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:99::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 13:43:55 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:346:cafe::1f) by PR1P264CA0143.outlook.office365.com
 (2603:10a6:102:346::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:43:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:43:51 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:44:59 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:51 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:44 +0100
Subject: [PATCH v2 02/11] media: stm32: dcmipp: add enum to name ISP subdev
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-2-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|GV1PR10MB6146:EE_
X-MS-Office365-Filtering-Correlation-Id: 78a583e6-e23c-4628-99e7-08df520ca209
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261022115727099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|261009221727099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	DRk+MOciH8+EKBc8I4DT4VMoiJVLT81OTbbFyL7tQkZuRO69qrr0w3V6NGORBlaIP410YNdOYjx4KlETXJtCy4My2EmJQnozYyGpX48Y6nyx09g+lF3ibiUu2DoOUFKIploetBQRJvWdvVxi/Rjsw9Qxk6mDgc1gFXgzGMTeOe5IUzHESI8t8khHk5Y6xa9c0C0KT6EjHFqPV5DbfJZ+h0vXaNk21FdpJhfXyKYHnbQuppnETkSDaT4bi+9yxiyD6CtRx7LFLpGEYVI78Yi9ifn5yYPEyhpGZ2Ct6hH+KgZrSlEFE5I6xQ5FM7XffpoL/kKdACDknl7714N/FIpO21F1MRzKNPiGKDCAJlBUJw4r2DZnx4pG/a3yovK9HpRA3P2v0jdp1Yb4vYtMrQ5Bk/WCm+MxiF2NVwhsqFn7A3WCkC66/Kc+q1wDS2pYVO4VGVTedh2VXAsXYR5D1ehFluJ+i4NLU80krBbVAP7zq3PEP3veiTohCWMu4yAcuMSEk6Sssd3enhD9QL4ndWZFeqk5sw9iSmUG255V94ThGbrFPPRQa9DHb/XPb7elMrvwbAFx+cX8uoVTKL63Ip0cXvT1PAx/buztc/bKnk7I9uok/rS4N5fbksYYFbZ1/U952k1/B4amW187yLVp+dDAeGo9r03jNO8whFmG6RaoyZAgKxt9WftffD4xeY/fANFhzLC9oAQ5hT5VV8dLjamnEw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022115727099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009221727099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FLLXRetmjsOLDXiav0E4DjVB1W6SLT04iJAQ3QTEnkcNSEqPOkP820k+HhG7ROLmOOKlzhxqKh17TsVyVkVmjE59b9ccFOA8is5phb2jTqqkzXW8OCGAvCy/1JH8kjtSIO/kkVAOuNo5LAZbe9nvUPKCZ8CXaDLNF2eg+VwZR06LYmlpqG2e9AjgUHXgXaYNpmy2+k3F0PK1V/eD8I2WsVXw5NqZB3a+LTWZBsXHcKIsCFZBownUHc9zOE1l3YFqcxz9OXryN2de9nXYl121vEbgCjUpJvdBkdqXYN95wWWahGK1cLMISJqrnvCfsVDlZs8bvj7R34kcLG+Jmux4hAmJFfEJBhopGRlyi/aSPmd3KAmWsKEG4NWvNp2/M+SB26SVwbgxrMSH1SNy2D4eTn9sH4wRPd0oCsefd4cJR7vM//j0bl+EO4am5Mr2o8Z6
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:43:51.9348
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78a583e6-e23c-4628-99e7-08df520ca209
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6146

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

