Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382725;
	b=ThEM4tR01SC17UayHo+LwrbbWpSQQRwWiBpjyjv1vPIsBVG7WXrnTGwuYOjQyNMDGvNK
	 jD9yjSny0Z8UWRtzBa7Sd6dK1ZZccA3ehTGFo1EcQLknWPRxQfsh3Q54C3qri98PE9zpX
	 ceIW7gO71ftVbygt6/92K65yEh4xRVaewYwcDwwZhs31Jep/2K0Zo9ZVxVYk5Cn9z6tOa
	 S/IxgHfLvRvJ10i38tYE5YBwHEmnotvM7A1OPBHEsBHbllluAqdOwcf0pW+fhfHp82TnZ
	 4mmsaUlmuXlneDv/KsItqA6SDUHldyKsRt2P9aTLduMSUwj6GJMhmgE3Ks9vRSAuxgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382725;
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
	bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=;
	b=wHKmWoCdQ1fWd5fglq5qEf7bdQH0T4ouZ5t0svX/YeSWAoVelBSh6m+Gp4cz/BNG4bPc
	 6e+81Drwmb9EsybOYcacaARRnIvYGvTExh/EVJ8RkLQ3XU/yUPeN0CX3KJ1f/O1/ZME+9
	 AjNGknwoNMb4O1CiRQi/oZhUELmAiE91txS3lgwDPQ0DssLQdTuhMXZKvsm+3qUcN1WXF
	 tW9HrdN63mKz3F/DCXu8t5gfVywuBrTIE0ysGdR5+LF8jWyQgTLRWdaUWatXIGMZ8pGea
	 YVFkipH7ubqTNXSQaP64r39oc8GjREYRYFZDMhyZif4HXEEFPvzLX0KxQjIgMsOrXTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Px3SYjuT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.25
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010025.outbound.protection.outlook.com [52.101.69.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336DA60A2606;
	Fri,  4 Dec 2026 11:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336DA60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Px3SYjuT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FS6xIf+sezyW4nX74jF3qWW+0rUhlpWwQgtP6ifU7IkAW0jRnvrZbexObhRLo1seO9qEJcVt1alptVtDpk36nIi2JPJOUfV+wvEl2lP2f1iQjulzeRTysheuoGT4bC2u0XvSQfFWG3go2fDcs8e9EPNibaIN+xwu/83tArQSOHq4/jwLJu0UhOY/433eYvHvU0mT5OjEcNzaQTTlHjZ439CGre86ctj2MiDtHk7uYMU6ZhmFd/QtsOmsKs5rQ2SejUSqykCHHzfecOICEGF77LzC+8pozeAu+XxLex+4DsGpBgYqwlv8UOQlvEod7kGi5DZwWemEA1ZUyX+SC/miRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=;
 b=hX5j19oyJauto9uamtSCB0lQ5vRlW06kzr6QxpM8fTN9KZbRI/9ir1TC3uD9su3tWrndK1oRgcBYW3HhCFf4zy6LpWBYxVEODIOORm8lWvyQmwDRqYHqUTwZEtnqteg4meKwCpAuFYJBBIfLxuSCQFcdQLPG7pC5jw3oSPa5jwxKVfIGItygMxHdwe+jvvcYZNPB9OxjT8HxH0Y+e9NfF2W7UEWJfgCeH88xSMMiGgBIVK6NxcRyb4MRMThUm//I1oUSWTlsS60c3+dLr+MGccDMSJuD6qJtGuQYJ4SULWP5HfTSLf2Xf6L0Ha//HQ5I+aH0CfvPxYXPRHjxH5QXGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=;
 b=Px3SYjuTk0dRRAL0tUkGx+ZyaLF7WZ9cuk0EiuY4hdxptDdtK/yly3A5Hj6WDcfOqD1y0nC31mK40feXKFlBwEy85G/Wknxvpt78kIhB+wHZ8snkFYZqYR78alx8zTEFIpevPC2ig0RuAk04oqctcWO0TccwAK5ylpEQmCKG6SAyEBFkdm7xFytJwsfNU4g9OwCNjk6yOMKGXOJXBDutOQtBx3cmTMafZUG7mQuehbpIoyrAIxG+mkjk29l6t19DqBKmVN+wFLvJLRKm4uzjJNTvw3128Q8MQVD3iLlvFexXbHHqVJTdtjGGYyF1vZeLr4qcdgZUX1c0wdu1iK2gwg==
Received: from VIXP296CA0036.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:36e::18)
 by GV2PR10MB9629.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:327::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 11:11:56 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:800:36e:cafe::4a) by VIXP296CA0036.outlook.office365.com
 (2603:10a6:800:36e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:11:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:11:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:13:16 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:11:55 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 12:11:38 +0100
Subject: [PATCH 07/11] media: stm32: dcmipp: isp: expose active sink format
 & compose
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-7-e809f8c193e6@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|GV2PR10MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: a1c5db6a-6f69-4021-60c4-08df51f768c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	E6CO8uSaXWqkCinmRB3m15uvKAqLgf7gXvuXxSKBw3H996biQbJE5SY9TTDy8sTqYSWCh1W+YvAChFvkTLMqqBVVGJDoMyDKlfCm3uZalgEFVbaEmKBia2WpDjvcCD0a+/KG8MUZnUQeT8IQCQL1uNIxamTC1zl9wqd53d9+ttCg0cMKOKEwiWymdeWuFgky+Fy5ILOBMjOONWmSXtMo3rwg4bDZWIPmQAc1+Oul+pXM6oFWtREz50nG/u7R0U/TibA0yqK1dAn3vUqraq8HA1W3TVQVmyqaFv1S+eprDz5sIFkYLva3mW0FU2sIq7wsA0B8AaxlmWEb9Rjlcgofz1cJr4lg0MH4cXVlAAOZlztmVNT9H15pBQ7H62GJ2VYrEl1ouNcWFAiqMCHFgJKQpzUNXM9afZc38PyRlJQ+DcDFh1FDHTWdFxPejRYDNSOPRdS15kgllcLFL8vntNZmgoVxeN5ZADvP2uKHnU3jlKUq9p99xBoOT1Be+5U6n+NnSMefF53Mz3Py+HtltbZiqrufUzuAe5xCJQxRBXM3KV9JIdUr3FQ8ODYEpcBVA4bHbujMBnUjSyv1ooxtuTl/EkwsGrNm9KiuMc/f3O2gyU5G7b6Zvx7hKXMZ0QThAWm2eWoJTZ5Pr+Q5gv3fo4xZD7XFEgikweAObhs9BZogZr0sYgiJnw14Y4YrjccJ2AjIHqSesmb2w83dG1xGhotRfw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3hY/U4NPj8jXjlTS7DCSRbkKtwpeWJ/PJZwsImGWRrhmFZTekv4lbIQgqQ26MioMCqf1dMXIbtXznMaMGcPTWBrYHlTjc/o5FBpwVHr4Pe0k5dTN8yhuHkcWxycPyHJl95PX85woETL9qFOcbXwgi8hqz6w/32nMyxnSyYXl9YG0zu8rbBjDdj/dh+fFtcBcF1rrrREHcZrYH2me+unKnLiMJemjF7QG+TOs8Wz1X0A+PnG0f1ot9X5+3mr9p777X9iC5wsXuKTAA/1UbpXoRBu/K6+6YVDqbAYjFF1GIFWBBA1SNfUoiMXUiTzrNWrHheAV54u4MEe3BxgoybA3XNJqiAO6UHKxXDIJpk9gBQwgnYQsh00zMvJE6dmf6N82tCN0l8HsIttgd/C8d5tnmkHVRI35BR016+JzSxK3jMnQ/TdV6v05X408llgtlAM2
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:11:56.5807
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1c5db6a-6f69-4021-60c4-08df51f768c7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9629

Expose the ISP subdev active sink format and compose size via the dcmipp
main structure in order to be used by ISP statistics video device.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h | 3 +++
 drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index b40ed25dcf73..21ee903ae3a8 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -267,6 +267,9 @@ struct dcmipp_isp_device {
 
 	void __iomem *regs;
 
+	u32 sink_code;
+	struct v4l2_rect sink_compose;
+
 	u32 frame_sequence;
 
 	u32 vsync_mask;
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index dfa3e27a02ee..4678b6fefafc 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -380,6 +380,10 @@ static int dcmipp_isp_enable_streams(struct v4l2_subdev *sd,
 	/* Configure Demosaicing */
 	dcmipp_isp_config_demosaicing(isp, state);
 
+	/* Make the active frame information available to other entities */
+	isp->sink_code = v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SINK_VIDEO)->code;
+	isp->sink_compose = *v4l2_subdev_state_get_compose(state, DCMIPP_ISP_PAD_SINK_VIDEO);
+
 	/* First VSYNC will increment the counter, making first frame 0 */
 	isp->frame_sequence = U32_MAX;
 

-- 
2.34.1

