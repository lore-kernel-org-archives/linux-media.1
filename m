Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391863;
	b=IEN7NxWohMcTX2qU8MPFu+0IaJhL3psIDQjONSw6/c16JJS6FtvzcCU+glFYLCOY/tMT
	 jEXzHZHm7jO30I0RmjU9I4ILJheJKg5+VVDvHeBjQJpdIcRxJTNvD6MeQFQJO2gPDBH05
	 dJ5NiqTx5w4NSTpq+VHqQj5rU+SmC/Y/WUknj8iti3IWFGQsYtC0jS1GDBGaUZ3Wq8ww7
	 TAZ26dYkRu88nrTmHFzD8QVZD8c+oaDZKRD9uB0Z9gPg1zyDjLiXWc5MKcmdw+EVWcn6Y
	 vCHxn64RNUUyFLaMMx2pPg2KAD0Ao+I+VBK5pr+RZYFUA3CLTFrHScsa2bcA3BPU0lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391863;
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
	bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=;
	b=mMJ0LqJupWS/DZ0YDFn0PQwVuyFu2I2rT/HtocCmmnvEkUQRk2tPhs4RGlS1FKO6vyvB
	 g+iRPMR/DYUsG2netpyxjJrDyO5nTziCiBbXeGErhXFtip6IaMeL6kiKf++IrJsx2Kc7C
	 aCH8oBySSdzani3Te1QBbzWRNIcDphgQTsPM660NTkCu3g8MmyYHtNKGJvn9dmsU+8AlD
	 eUbnDql9DwBgNW9VbjGR19DRvQg1xGBET1tIvPXED6S02bcSFLySERfCBymGGIYxHDKUo
	 Wj0XWn2UHEyjoK3THEKfglaomSqmduquYwyAHSLn3XJKs0OWjNe+tWpo3GpUI8kiNLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="n+sLLeZ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.47
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010047.outbound.protection.outlook.com [52.101.84.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEE7606A338;
	Fri,  4 Dec 2026 13:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AEE7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=n+sLLeZ/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JCyQDInOCIFqowX7/AhfE/30/F7k4CIHbtWwFCDRuU+R/mTsRbzxjcAaH3QxXLCZwJeeXWzuylpTjcZNNfzZ0fJQ12ilNN29GHL5S0oaRxxIHLJWuFuqLr0fyHYT66diontKchOnojJxDDB5eZFZuZXYSvf0rcAWEPrR9gJ5wKt2gS5KzlUuh2oUj7YZsTiHMhOTFMjYnd+Rg2iY8AAUMkcJoDpOKy/1X9Rjxy7McuOY8zMHwucZC0KZZ02ND7iro5oMwbt9GtTmDoGHXVXetgLNvZKfOu1snBjAStWZ38pfxMShYdwZjBgoL0tVDNcpKsioEI0G6LKoimIXYHusJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=;
 b=RNCjVOC2WSyxIQLW9bRsC0U/7aJPINfoKmWZHgafE+WxyaqJWQzue1LDNlVQb0ID+OrZDbsMvj40FPTTl5va3bI1CK1eJO4lUQznHpN9SqGZMGrVLGl6gMBttX6p32bATnMG6JY+wRnCLnEaDA56AlIOXb83uvvOHD8bBpbw4S8iuCopy4KgssJfR+SxXKMttz7UntvigwUi3GwV2dZmeL0w6NsXE+6xVQ3vBZ0B0w4HCv3x/4mkC2B+OdrSD+YyKJ7RhSeco+m7gl3QeUegaamCaFRE8XNzeuPuyen8r1roY4Dxmxupj7yWRUtCdSJuTv2fNShAlaY4fuZ1NwASWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=;
 b=n+sLLeZ/hr3cIziUzdn3IyxlqmPzXoKWt2B9TnhJPoFYtnE3zkIdaR8A3K74dKSafDYDuKTP2sz+avvEWJlyLUYwn9pe2aZpylPi22enHpVCRNm3ovyvePZTekhYuMIcgkjQRwIZRmogAfjyjVTYFUyyBCUhQFegvH4SbhWvaTz+UWMWdlNjVeMZiU3WkTcg+M9fF+v+gK3Lx+lSpV6QkaIhjU7VPJvTW6sJZEgVJdX2qN9cpVCWHgdDZiDel1Rlu+lJKpTym5lE44Vo0432mx4ey31zHgeKCLo/O+VEstqOp/UpbSvEAmTMvxt9conzo7WfVg2WGb2XRi244JX/7w==
Received: from DU2PR04CA0085.eurprd04.prod.outlook.com (2603:10a6:10:232::30)
 by AM7PR10MB3463.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:139::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:44:19 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:232:cafe::77) by DU2PR04CA0085.outlook.office365.com
 (2603:10a6:10:232::30) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 14:45:36 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:57 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:53 +0100
Subject: [PATCH v2 11/11] media: stm32: dcmipp: core: add isp-params &
 stats devices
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-11-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|AM7PR10MB3463:EE_
X-MS-Office365-Filtering-Correlation-Id: 72ce95f5-34f4-45a6-8383-08df520cb27a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	w/YTMZ0SP6CYwnXDi1+Eo6Y6QvqS2FLv4EGGzmrsx20eCV9JGRxC7y3lPlPmHXwecPumTxwCd59v69Ha+YrzCrm3S+NISeqN5xY9HGmd0ONAQq5Y5o7qG6OMdBGf73uu6xPekuLJm6xkJFcSRio977gmnyTGf3hFzYRVvMfeIzOd3caCQB/0PPpz33bP8bxlvlaeMtnKcGEFyPzOYq+R5vp1n+Avpl7R7PhMA2PcVsIuxt1XlR5MTpwGDloTxNh6nQw1Efh23QQztlij5WuNI3ZeVL6PfWTHSxwndq7tR99vgOkreex3QqsNrICysTuHaLBN7QrsoscJ27gBgvWFnM+3tzYpq8e8h8R/c7oFa4c+dOFvxFno7b0d3wqs6R/YG5GWAVv5oUD4akCgx6r1rkE9/utdBqa1gN6vc1ZWFYJNvQDrMSN85E2n2Z8guN4eWDJAzkcNjRwEiURv2QPDQdMRhvHvNhFiQdfGYVyNaBeqBzuHytQtm5MJkA1/78UU5OykLS0ncZBIThv3y4Pwotfhld9cEk9QsM0eONfv6rYp9HbWytGmFrSAfY5N9rhhy799SSa+XmGRtiSXe0YheW7E3V4axYuG+osdM1/lgjNkEJcgo8MBfnevBwwRUJdDBiBYY4V5yQ4fxoF85ETKiwHAdVgKybgihvbiPouFL9qPIBPzSByPiVktVBaBUz5W48JL8cxZFn1QmSoVq+Qocg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ec3WBfBIic+I3CPyf3UF1NB/Nr8hBFYwuMC2J4aww6AMHpAZ0a5Gh+Zl5OW+76uyGYNq5/dSbfA05C/CpbSceTvJ8onn+LB+3J++Tzkwaxi0PdE9I3h4cLmxcC/aDvtzoC0Jc1ZPMHO5sdOQ6fMec6Gvg+wyWU0QKDs+aivuqzHT4xzyF6EEu4I3zKYz0RQ5BqeXJ+tb1GaT+vG92WVGqETt4n/S200nA7iDW5GFknxUyQZrJ2qjcLM39OIV6w8krSezZWpYCu7HDoqThllE2j8+xNQ1uBsxtoAgmZ0+K6R+/cWwAbW2PMQfb4X/RJVaps3BIN+nD10jHeiYtBEoMVb1eBPDDz8n2c6cNQelFI4LtrMaQW3wzla0ifAxaiOL9i4FN4I+kMJGt27GjfB9P7t7gMlsmuwuZwc8DDxMyeaNO6wVFefHH2lv3Gckf2kr
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:19.6244
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 72ce95f5-34f4-45a6-8383-08df520cb27a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3463

Connect dcmipp-statcap and dcmipp-isp-param devices to the isp subdev

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c   | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c
index 59481be9aa82..d3c85d8fdf70 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c
@@ -80,6 +80,8 @@ static const struct dcmipp_pipeline_config stm32mp13_pipe_cfg = {
 #define	ID_MAIN_CAPTURE	5
 #define	ID_AUX_POSTPROC 6
 #define	ID_AUX_CAPTURE 7
+#define	ID_ISP_STAT_CAPTURE 8
+#define	ID_ISP_PARAMS_OUTPUT 9
 static const struct dcmipp_ent_config stm32mp25_ent_config[] = {
 	{
 		.name = "dcmipp_input",
@@ -121,6 +123,16 @@ static const struct dcmipp_ent_config stm32mp25_ent_config[] = {
 		.init = dcmipp_capture_ent_init,
 		.release = dcmipp_capture_ent_release,
 	},
+	{
+		.name = "dcmipp_main_isp_stat_capture",
+		.init = dcmipp_statcap_ent_init,
+		.release = dcmipp_statcap_ent_release,
+	},
+	{
+		.name = "dcmipp_main_isp_params_output",
+		.init = dcmipp_isp_params_ent_init,
+		.release = dcmipp_isp_params_ent_release,
+	},
 };
 
 static const struct dcmipp_ent_link stm32mp25_ent_links[] = {
@@ -131,6 +143,10 @@ static const struct dcmipp_ent_link stm32mp25_ent_links[] = {
 	DCMIPP_ENT_LINK(ID_MAIN_ISP,	1, ID_MAIN_POSTPROC,  0,
 			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
 	DCMIPP_ENT_LINK(ID_MAIN_ISP,	2, ID_AUX_POSTPROC,  0, 0),
+	DCMIPP_ENT_LINK(ID_ISP_PARAMS_OUTPUT,	0, ID_MAIN_ISP,	3,
+			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
+	DCMIPP_ENT_LINK(ID_MAIN_ISP,	4, ID_ISP_STAT_CAPTURE,  0,
+			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
 	DCMIPP_ENT_LINK(ID_MAIN_POSTPROC,	1, ID_MAIN_CAPTURE,  0,
 			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
 	DCMIPP_ENT_LINK(ID_INPUT,	3, ID_AUX_POSTPROC,  0, 0),

-- 
2.34.1

