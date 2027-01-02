Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798902402;
	b=TYHiz6rHF0MiDTBO7fGca0jBEqwItRr6BIhU950gFBBxe6XRMA5JaxgH9PSO+iAditqI
	 v5bJKUUggmzjKAeuAtvYQy2FFX6gJke/0gpZ3rl4sVlVSnvGszr5BexMyOxHGpJP9vvY8
	 kBJqrJlz9LFVjCz+7zIVoja27mASdz54t5OyOtnxslM2cdg4t27VNMghaKsasUpiN1u4E
	 0blQlX9WBORYjVP+3hj6feIjc5Ukugx8EAWJHF5Z5NsC8SeRdbo5Rn/gfV6ohQQmWI4lH
	 K8g4EdKVZfD2vyYIzag65mvRhYmhKhfemYlp+QPBY94uCUA+xjgagAcBrZ4ZgRJYUFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902402;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=S8W4GspWR8p6lsTvxI9zq8JnKvMWFfM2NKgXalhn9f4=;
	b=vMsREwDYgYV2j+/m/qbF1Aa9NzOJkN7J4R7RQeISXuBPSk4ZGzHclbc+wJ8/a5z3/eIt
	 eycTgmOAFe9TEiYUmS/bTTxipGYV6Qp6rqwsyk6ertmwCh4Z9QYV7hpsO7Q2BSTFo8Ag3
	 C7mBcl7E7xzL5vU/zk8eqxKiIdAy6aynP4H5zgEfJcVe6guQOH/L0IxZWkmN880kK9XjB
	 JnfocV7fNh5dLR/8RU32wlq9NYz+F7ZDibxvN3qGhDpDCixMWF2eBwnauOoP5TEXBELug
	 6MA9E5pBFkLbqtt1ru197eP9EDsZYL29bLR2EEZgGuNYUc2eBmRAxHR0Sba2ZaX+DEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=VmPuuqjX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.28
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011028.outbound.protection.outlook.com [52.103.33.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AD1606A31F;
	Sat,  2 Jan 2027 15:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=VmPuuqjX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q+8kQEJFjBOvTPbofjoG8CeLtGAq5Oun33jVpof6BtBPHsOivLpVnrYgai/dZfWNc6HpsLDnxZ8LNlT7VAFFTxd7Cv3eeuugCyDD3cxsVV4kxRPnNjnV4YK50YcGjI1QuXulQFx9fgHtWnAf0Wu7PAicHO/2Mh26uf/e0rKmLNLCXJD0/4kAReNgIY82JC63ZR/5Gdh3msbzQr7CmQTzOJw1mY9DmW/M2erGYITR9W6FxtsNjOY88LMyk2FwG2r1Rfz3Tv3MutksTk27ae8pGiuO6u0f+pk55HAPHfi5nmocFYR/itDX00HUW/V2f0GRhfNcpl2ZC1EjWpESxmxIvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S8W4GspWR8p6lsTvxI9zq8JnKvMWFfM2NKgXalhn9f4=;
 b=DFLgtE2i9dCO7L0JXxeeQr7+IcFTZhaj1os3S3QC0g6etm38LYYpi1Qn0MznIRLhYtWTu1CzywKczQlsr14+X26dB1WzIBMT135Ej28YVj67QJl7bxjzzFOf655kKUml52CD+vjFtpCEf5GjHStz5ieeWHO1k+euN6I7RJkaQqxc5KtNydgJ3D1rdb02od+FJldKd9IX7Of1beZ7S95XYiR7UEClZWikSDtDUBv+wudIO/MQMKbbEvNEfKmmfyd8mwk6GL6Nq7aRHB2vwdogHEKQAT2ZAnrLFwNENTxaH/PeZekFl3H0xiffMKoL75J5deEI5WartcN7YdokFMAD7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S8W4GspWR8p6lsTvxI9zq8JnKvMWFfM2NKgXalhn9f4=;
 b=VmPuuqjXp6PTi4cWArJOK743fQWsESMzt5+bUd7YZMdBmsTuf9u+QmzLTTyuXVR7ooHhT7x1ituBlwHPA/ZDLY1LGEKgwyMD3MQy0ztoCdiVi4bM+t28ePgi/NI16U+pSewRFBLpWoPUN9yJyJN82dlCNzNQsRgMe/fnMzsuv3HT98zOx3OXmwxOZxvIow7UxsOjVK9OTduBFw79mXRcZJ6j0SpFEpg8LFd+6+nOlGmDLX+aXp73HH0uEFClH5gJsZJlHNpJX2Mc5z58fe5in4bBUwEYPQAhiCPxMVTnGQ4YhaXSLbVqFXPCLvevTR1836z9zb+M5v+UAJE/7Aawwg==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by GV2P192MB2614.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 15:06:38 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 15:06:37 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	linux-media@vger.kernel.org
Cc: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>,
	Tarang Raval <tarang.raval@siliconsignals.io>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH v4 1/3] media: v4l2-cci: Add CCI_DELAY_US() support
Date: Sat,  2 Jan 2027 18:06:27 +0300
Message-ID:
 <PA1P192MB3260525D2B4E9E5FFD7B1458B72DA@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <4c44ef5f-28da-4659-af61-fdbf8ac64386@oss.qualcomm.com>
References: <4c44ef5f-28da-4659-af61-fdbf8ac64386@oss.qualcomm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0090.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:c8::14)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20270102150629.58343-1-kkituyi@hotmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|GV2P192MB2614:EE_
X-MS-PublicTrafficType: Email
client-request-id: cadedf84-64b6-4f65-b2f9-2d10c87a0c4c
request-id: c5299315-6b55-4bd7-a3d2-08df68e1ffa0
X-MS-Office365-Filtering-Correlation-Id: c5299315-6b55-4bd7-a3d2-08df68e1ffa0
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|260925184616899003|25010399006|23021999003|24021099003|15080799012|51005399006|41001999006|5072599009|25031999004|261223233016899003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?On92cRfYYpyGnUzNQskbXxZO1uhYUSwxQc3/LDE6AV2ntlQiXp+O95/DCswV?=
 =?us-ascii?Q?wueP69/sOzTqnxSq/dFSnxQ64QQOpXxf2Ep9oVKS3RXSiWdoR4L0x1ftnUw1?=
 =?us-ascii?Q?8rgHXWmZqm34oxz413aXCph3DMVaiCH3d60Im1GZKqQMY/1ek6PekcErPhrN?=
 =?us-ascii?Q?TBgIRSHhrwkLqMeD8wqpFOqzAhfYgsEB4xHUQbtZj/wl33mu54s3c2lNRktf?=
 =?us-ascii?Q?1pe5dN5/ArJo0KxpA768yE6CYERJHZdAw7VQqDY0wMTdpG83bKQwHOQuU+tr?=
 =?us-ascii?Q?3kodRo5zF4B+UK93sxzimPM2suzUs8OjFcrRBr5JuvMCzoFuMYQ5FvzRPUzw?=
 =?us-ascii?Q?1RABmWGjOYuPyiasSrioQVsu57dJLsNENt7O8JmymgseThjbhP6OpBJzhTO3?=
 =?us-ascii?Q?sBwBLRpXxDruX7YE0z9HX6swC2KCwrtzBTlQc+UvRPMvG3YoYFXBWv/2TjZt?=
 =?us-ascii?Q?cAJeu7YgKwgwXDTJjZ6lwIX4zjarXwbWxY8Ci+Kz8RDaII23Xmqa8zmM0s9X?=
 =?us-ascii?Q?ZIipOmUfRlG4PgWs27xatTM0A1FUa7AxMlGmZFOSg0uzwUYKoT+D3egUVftn?=
 =?us-ascii?Q?SB2t/UZCgKPPejHH2h07FaUMOIBUICzEL3VZuJkSPfQobMyx/JiE2aPzFBow?=
 =?us-ascii?Q?69vB1VHj8eZWPZNOPs/MZeLjdsFVmAZNblD/HI6Fx1gMdC/21N12ILnOP952?=
 =?us-ascii?Q?llHH2Q7+wTiCkktqYXrWU8JKnA5hCLZ/fdGr0Q7Q22qB3wGGrgQ1DFpSwnym?=
 =?us-ascii?Q?1jaPIH2oS+WFDb3xOzbfQ4qrQBZ/ZESGUzLprwurlkzIrW5crtTBtt+pJVXZ?=
 =?us-ascii?Q?+FORgm4BK+diISeIrIPTy9CO9z3If5LLywQSr48LNk9bzEqUz5JDIAXn/CFG?=
 =?us-ascii?Q?VkbJISCSNyen7gZAWSaevRyB6hp74Hi0nlbqARatyIFhjtOh17+6S5fNm8Ja?=
 =?us-ascii?Q?gPBcdsjVnbLDCEsPxL/FI7XG1+rEidxIonsNkIpYgpxkDpKSYt6BQrGDJqNC?=
 =?us-ascii?Q?Hg0tKqTcmGQASU9lEWP9nTe3okobIgoji+P2vo1frTymYDI=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MqTUn1+NejIT3YeyECZ9RHalcfTZXH4vdeeLVDMVeo/7XdKhnXh+sDfa9D/p?=
 =?us-ascii?Q?sN9zPcOp9mRcocmsydHU5OdZWJHZi+TCoLIr+V4JpuysZ610TWy+RYk4PhqS?=
 =?us-ascii?Q?MKHY9VCPDrPAq2EyrKlv+OnpyLDK8OpS82olryBFMP8sdjCG9KD07Xg8fXjI?=
 =?us-ascii?Q?qdAZttw2PidP8F6hJlaXVqVy6/8dk4Y/TSZ/RtqG4SEf1pdhlRGyD7lhi1JB?=
 =?us-ascii?Q?G6WLWRSWO2eoVOBiknSRce+B0oVNmNHg2W9sXYbEHMnuLIJZSIfg/TVM/DUf?=
 =?us-ascii?Q?RCo/RrJT38qrKlvKe+YCvYOXNNor0UFZd776v1W5P/12noKTCClnBOOxlktD?=
 =?us-ascii?Q?LSFzq6ffeXRl2pnnvDWZrlBrU8NsZaTOae72cuvpr4gd6kQr6SuanUcaYgcd?=
 =?us-ascii?Q?9OBd6FGlfi5VCS+ma7KkujSuWrDV1O2rWPMjQmor0ZSFWtM44pKLqT9GZlJB?=
 =?us-ascii?Q?B+z2s81MolCqgj9KAyp2z0o9SAg/3ovw+YFg9mZIa+dnBrd4RbIe2R/+zxu6?=
 =?us-ascii?Q?i24CaXzyPdaZc7TWvlNGKg5Ucy16lXUKsHiMJhb6MAsZFlfX7VMVviZ2QCdX?=
 =?us-ascii?Q?0NU/2NhUr1R2k130m71XSLOx/pOJg+QeZbqVuBWIWD8ubD/DPS9SPO8fZaP9?=
 =?us-ascii?Q?Fbzw6MmdR+EiVCl6R4T2QV1DhWw5OcXacDEp1BMOK5yujgZ6jeCQw3vEmjZ3?=
 =?us-ascii?Q?lOnKOJQ6Qf8Bj6Cn1v/iZsfof4DmW/jZZQ3yIJEszzgUuky8ZXEmJsJXG2hp?=
 =?us-ascii?Q?Inb72Czilt9TVmwRsYzeXmmysEyMSRCLGybrxS3ffq1BfwmzUTEeXKjht9Md?=
 =?us-ascii?Q?qwWe2Pb0iJ0g4wJDWBpdIu6+/b7Xc9Gz08L8B9bhwO7UPWFL2KEb5TclonJb?=
 =?us-ascii?Q?O6Z3UYg150GlYyBtjU/vmm5CobqWuxmy0Azf1CrL+cvGwdVH1CH9qHSCQ1p6?=
 =?us-ascii?Q?b4shpquBGYrb0Kukb2SRIPjvEQfMErXNJtadN3QR1Ff2UbfncYi+0+A2droJ?=
 =?us-ascii?Q?zB9mknIds7lHz6aWSDNtXpjrapCBDrsw+TrFUezrYxRBf0PLOOvtuU1WNs0M?=
 =?us-ascii?Q?KX8AmZP+XmQwV9w4QEtCVjvH5KQ8KQmawX/t5U5XsyzXyOvxL9zxTqdz3Hmj?=
 =?us-ascii?Q?mHvePcD57q6YQWl03/Tk7QpMguOZQERUxhfMzhhKOEhRSSk2KggjpbMCIUUW?=
 =?us-ascii?Q?AFNVckbWiqT5hM7gbB+93BL+OHX2IrHq/u2bGn0jnewzAztpig8+VBTamgqp?=
 =?us-ascii?Q?D3zGPaBrpdift21y6xBCA7bn1Hd0oH1JAGxcjtsH6dE0WGB0H/FIu3a3P9Ma?=
 =?us-ascii?Q?VXjXEVxDOZw2SWqSof/MXd5yEDXcQyvY3czZNIbvFoSqhW/92vod6yYD1twa?=
 =?us-ascii?Q?RAfAd99MnQ1UYaviaQt5aW6XINgt?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c5299315-6b55-4bd7-a3d2-08df68e1ffa0
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 15:06:37.7442
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P192MB2614

Add CCI_REG_DELAY and CCI_DELAY_US(us) to v4l2-cci.h and handle delay
entries via fsleep() in cci_multi_reg_write(), allowing sensor drivers
to interleave delays directly inside cci_reg_sequence tables.

Suggested-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/media/v4l2-core/v4l2-cci.c | 5 +++++
 include/media/v4l2-cci.h           | 6 ++++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-cci.c b/drivers/media/v4l2-core/v4l2-cci.c
index 1111111..2222222 100644
--- a/drivers/media/v4l2-core/v4l2-cci.c
+++ b/drivers/media/v4l2-core/v4l2-cci.c
@@ -173,6 +173,11 @@
 	int ret;
 
 	for (i = 0; i < num_regs; i++) {
+		if (regs[i].reg & CCI_REG_DELAY) {
+			fsleep(regs[i].reg & ~CCI_REG_DELAY);
+			continue;
+		}
+
 		ret = cci_write(map, regs[i].reg, regs[i].val, err);
 		if (ret)
 			return ret;
diff --git a/include/media/v4l2-cci.h b/include/media/v4l2-cci.h
index 1111111..2222222 100644
--- a/include/media/v4l2-cci.h
+++ b/include/media/v4l2-cci.h
@@ -45,6 +45,12 @@
 #define CCI_REG_ADDR(x)			FIELD_GET(CCI_REG_ADDR_MASK, x)
 #define CCI_REG_LE			BIT(20)
 
+/* Flag to indicate a delay rather than a reg-write in a cci_reg_sequence */
+#define CCI_REG_DELAY			BIT(21)
+
+/* Indicates a delay rather than a reg-write in a cci_reg_sequence */
+#define CCI_DELAY_US(us)		(CCI_REG_DELAY | (us))
+
 #define CCI_REG8(x)			((1 << CCI_REG_WIDTH_SHIFT) | (x))
 #define CCI_REG16(x)			((2 << CCI_REG_WIDTH_SHIFT) | (x))
 #define CCI_REG24(x)			((3 << CCI_REG_WIDTH_SHIFT) | (x))
-- 
2.56.1
