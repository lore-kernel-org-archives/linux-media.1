Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818100;
	b=rWpYQn+iWBsvN0l2evnxPKMeYHSz47ugKbXVUoQ8PgM+QunBWc4wnX82M4wgT745jPkA
	 Um3d6jJ/I8B02N5L5XpZiMCDPgxp7j/jg7CUoMoTExUsnJ1EgVvlpYKxDXgvGfXfwIHuZ
	 O6wp06fBqmLDqRMQhE0WPcB2tz1mBxBSqeb3rvmFkgFI2fGm2fsbp849WY9gSyDUkhYCh
	 aB0kZ5GarSE6jpCfSyHUq4/VNKrw/BDRVUjDfIvBjg65wMe6R2Y/KAe/Oc92SKWZULTKD
	 KCnwbgjYtdchbD9I7+ntprVNeCN/Y4t/7APTEt0J8GaQzhbgJUrpJdPkNcqUzh+aYqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818100;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+fwKpXA2erRwzzh6IdlPqz5vgo1jI92MqGWssVktTls=;
	b=LVmXa8uxsaMbAMbEnaqtC77AdWCCq0vKHf22iY9UxZNKdhFjui2AnOB+31rqjIfpISmE
	 Qsyf3RYbhfXZIKQ2GjrJMOWJmwhfQY1LKQs5xPfDk+MyPwQdVtI04Ya3ZQq3isysKLJWN
	 QJH5pXHwnqK8PjDdPBn/bCsYYhh9sPoBJ06oRI0gOM+mSg3+OaFfA8AnkrXmxiDGzgRzX
	 U219B/rSF7Qbe6m/Gl0mktktYEiglvOeNfVla5UgUJDs1xXCizxx4loYRmDIvPIdgXVDu
	 sC2K2GqWipt0/5pFDV4S3f2eR0e1gBEOKBGHeRyBrulKI5bz2cOshSMtmQDyh7FE4RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ep8LwRnM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.43
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010043.outbound.protection.outlook.com [52.101.228.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1DC606A31D;
	Wed,  9 Dec 2026 12:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ep8LwRnM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mCz+pRa/s5T5WKuebyZe67CPHnBSSsLhbztrtjo+NBfhxF0n+NdBwweHEDvfXY0Ej8WK7BN3MxOaOgiJ8QsU/XZLdA77QA7Fi7L6kjWMSUuhjPu4SOikMaL2D9mAJiokGaW+hxsNOMZKTA3JuZ9t06n9htqPKQeyaLpVIfjsb5HkBooprs5w0uzUZB+//ntXVJRTXY37KpxGNF3F5HszFlCkhIJtTj8kM5H6J5NVtzxmpZ6vhtgvmp38/4wyNsF/j3wE4dCxg94a0DxubpbT1A1Bo5IiPgzF21eI7KB7NLjOHM9WFiNV3TX1IXd40TARaTOZPLcfPogVtsWSR07Fxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+fwKpXA2erRwzzh6IdlPqz5vgo1jI92MqGWssVktTls=;
 b=cYKY7QL+4KUcSOUBa9A3gEoosiiiufuVuMf5opxlwrpM9CNJeR/uNLsQpct22/KSgUETuJWyGUGD92gEiFPpn4XIzVBVDRx+cuALkotYm0l0Lvm2IbcF86l42ODWzXsdzM8w205Yp1wcYhEUXpCdUREBKzkZ3Ig14jai0FFcfcs7QrA5Cw647YM+F4FkveqvgNoUL3qdROlNuOlDv20YRB3IAiSG8/rS2v6rSujmFzx17owwPznSiXIr+YMWqnwY7QHzMtLZ2G8a+sGXkLRhPUiARm6C3Nk8HdP1SLEyCPrxR3BwO5mkvs/5HcWSQiUiQC7Ccx+TvSpXy91oP7kslA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+fwKpXA2erRwzzh6IdlPqz5vgo1jI92MqGWssVktTls=;
 b=ep8LwRnMx0iY4E5i0hiBShl7tYI2QLIhxhG6nMThmlAlF0lAjWpzbPccCZ56GAgxlpMowFjdJMi3wZZJ2tGOASxORDmrM6uaEcOXp21WhuGruHRXO5+ELmBCyYQsI16gbylr1eXFhXT39JHjihm2akN4MCjvgX/SxhmppZlC5OM=
Received: from TY4P301CA0058.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:36a::18)
 by OS9PR01MB16957.jpnprd01.prod.outlook.com (2603:1096:604:410::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 12:08:14 +0000
Received: from TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36a:cafe::a) by TY4P301CA0058.outlook.office365.com
 (2603:1096:405:36a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:08:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4D.mail.protection.outlook.com (10.167.253.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:08:14 +0000
Received: from [192.168.1.82] (unknown [10.226.93.36])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id CC9383000225;
	Wed,  9 Dec 2026 21:08:11 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 12:06:29 +0000
Subject: [PATCH] media: rzg2l-cru: csi-2: Update RZ/G2L CSI-2 D-PHY timings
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
Message-Id: <20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-v1-1-2259ac671aa3@renesas.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ6CMBBA0auQWTtJ2wgWr2JcSDvUMVjIDBATw
 t2punyb/zdQEiaFa7WB0MrKYy6wpwrC85ETIcdicMY11pkWI68jqiYZpqAS0LX1GYMsmNyAM78
 5J0XbmNh7b2vvL1BSk1DPn9/mdv9bl+5FYf62Yd8P2HK5D4gAAAA=
X-Change-ID: 20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-160df8815887
To: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796818090; l=2911;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=yBMUYOnmaBkRXXacHkWOCiX78IQaxMXiNQ0FyqRTYWM=;
 b=WX+8uR7JjIfEXr3VX+XimybrSVJ+6qVAiI8ugnHv8XI9lOCaB4y6w1oB706eh1XxCZCqUxoBh
 Fflr/aQ6zPuAZNxyRwXshUz5nzb58NCbeUy/6S636xr3cYN0yXT5ayQ
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4D:EE_|OS9PR01MB16957:EE_
X-MS-Office365-Filtering-Correlation-Id: dde5356f-b2c6-488c-4a20-08df55ed1a53
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|18002099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KRg/ZFNyK+Mx41uyZI/MZw7F2JYWG3c6MvTCJXo3pXJBvonvuqapVNj/kykmS10w9i7gwaIkmhyKB5E2lNgoyY8XuM6ORNuxXC+kZzeZH2ww7Ga4SkyoD/KvEg6ZtJ3UqoItD9tV7Sa0PMar96XvySmzFgmtJz2PTAksmVvICfdv9ppJkBtk1H9PCwxI+iqA24D0NQdqfNXuWjuORngP0hxXlPEp4I9l1XIHNjOIgn/YQCr0yiNj+DWn48IegKBG372l1mwYwVjTT9pYQFXnq3VW8/cjOcSMuBarfXOiDvdtUBUF2mkdFTa+aXeWYGwEVEVQCKg9FP22AC3KkZZxzaht9gcd/0+BbiqZO7LY33TCiW1djvBP2Foq/c5o3c6OgAJJMIijhyQ5XfXDgpQpaYSBrENZBVBh+V1k9wjW7g+4bl7nwAohIqKgDeNIu7USrNoESpu7TvL2WhJo76gFoX/YTabMIw9YJa0GjSO/763kcLYTI3xXdeMxKfLCNtoZG6iW4cQubKRdo+06gJ3PYMMBazhROJoOdttnBZTA9LK1AX+JH7BpAyfUNLma9JqF3xCdpNW2HCrPBHIwSvZ5JOh/wKl0Uktk6BZBDS6O3KQAGBkPc+4rAbunEFimo8psGWPX1ih9HLrktOgQeDL17nQ1x/zimaa6vaT2oqrRGAWCY+HtfZMalsR3K9KO+E0v7clLsG2qkxQjijfNg1ebkw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(18002099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ksekJoisaHBudiMXZ8wq1pZSei9lDTtrYX3ZhJkoX2278o6kJGx3t6BpqUICPp7f24TSebBshzoWPzrU1V+KWL0DtauuG3iGUEoaHbkXKOoK3AGEOXxKlddVQhJ7MR1z2rg0yeoDmKXSODAjLuRuuzsCF1q4JOhzfjsyjjIpWF0xiq7bXqPqz1xSgMZol6xSpnwH0ezaEs4MxXhNWHp+QnG+XnzDAjJJsTX+Ze00YtrzB7shSp2mrzlNxFz9/pIMGsjSnyhdy4hrbN7Teh+MxsKJpO4BJzU3ipGdHRJ4IPdckyPygkDceNpArNjkZlT+99F2SExHAAV8jGB/F0Y+bx1qos91bDJzCMyM/HNBlisni7vn0GgDa2FTT0tHeFrG5xl4FI9IStcTPX5sP8GpYIh8XubdM+XjpU80QsyEjehy0tBW9Sb3G1Zi7vrskaZm
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:08:14.6652
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dde5356f-b2c6-488c-4a20-08df55ed1a53
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB16957

The latest version of the hardware manual for RZ/G2L (Rev 1.50),
RZ/V2L (Rev 1.50) and RZ/G2UL (Rev 1.40) all specify the same updated
values in Table 35.7 of Section 35.1.6.10 for the D-PHY Timing values.
Update the code accordingly.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 69 +++++++++++++++-------
 1 file changed, 48 insertions(+), 21 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
index 64650dafb22a..ffa2f138cbac 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
@@ -172,49 +172,76 @@ static const struct rzv2h_csi2_s_hssettlectl rzv2h_s_hssettlectl[] = {
 
 static const struct rzg2l_csi2_timings rzg2l_csi2_global_timings[] = {
 	{
-		.max_hsfreq = 80,
+		.max_hsfreq = 100,
 		.t_init = 79801,
 		.tclk_miss = 4,
-		.tclk_settle = 23,
-		.ths_settle = 31,
-		.tclk_prepare = 10,
-		.ths_prepare = 19,
+		.tclk_settle = 18,
+		.ths_settle = 19,
+		.tclk_prepare = 14,
+		.ths_prepare = 18,
 	},
 	{
-		.max_hsfreq = 125,
+		.max_hsfreq = 130,
 		.t_init = 79801,
 		.tclk_miss = 4,
-		.tclk_settle = 23,
-		.ths_settle = 28,
-		.tclk_prepare = 10,
-		.ths_prepare = 19,
+		.tclk_settle = 18,
+		.ths_settle = 17,
+		.tclk_prepare = 14,
+		.ths_prepare = 16,
 	},
 	{
-		.max_hsfreq = 250,
+		.max_hsfreq = 200,
 		.t_init = 79801,
 		.tclk_miss = 4,
-		.tclk_settle = 23,
-		.ths_settle = 22,
-		.tclk_prepare = 10,
-		.ths_prepare = 16,
+		.tclk_settle = 18,
+		.ths_settle = 16,
+		.tclk_prepare = 14,
+		.ths_prepare = 14,
 	},
 	{
-		.max_hsfreq = 360,
+		.max_hsfreq = 300,
 		.t_init = 79801,
 		.tclk_miss = 4,
 		.tclk_settle = 18,
-		.ths_settle = 19,
-		.tclk_prepare = 10,
+		.ths_settle = 15,
+		.tclk_prepare = 14,
+		.ths_prepare = 12,
+	},
+	{
+		.max_hsfreq = 400,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 14,
+		.tclk_prepare = 14,
+		.ths_prepare = 11,
+	},
+	{
+		.max_hsfreq = 700,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 14,
+		.tclk_prepare = 14,
 		.ths_prepare = 10,
 	},
+	{
+		.max_hsfreq = 1100,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 13,
+		.tclk_prepare = 14,
+		.ths_prepare = 9,
+	},
 	{
 		.max_hsfreq = 1500,
 		.t_init = 79801,
 		.tclk_miss = 4,
 		.tclk_settle = 18,
-		.ths_settle = 18,
-		.tclk_prepare = 10,
-		.ths_prepare = 10,
+		.ths_settle = 12,
+		.tclk_prepare = 14,
+		.ths_prepare = 9,
 	},
 };
 

---
base-commit: aad93774f39bea4ee00b68b379249152f24c3f85
change-id: 20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-160df8815887

Best regards,
--  
Diogo Ivo <diogo.ivo.sx@renesas.com>

