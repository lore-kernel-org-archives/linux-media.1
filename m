Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796704669;
	b=HWZmDf1m0nOr498OEc7wiw4JF1Z0fIza+Zpg6C6etrl/1a2vcAj3QSYDg2Bh08rdkqyg
	 ataXmgnhsNaWSzhOVhgvEd5vDo3DfsLveFNfdpY80sW/cHhUEvZJnkZj/v8grtGZ8ZnvN
	 oQetosEONKEAG4MraRuUxi8xOY93KCjUggXAY3Ikd60HH1qlzKWwOI9baV/1LrnIxh6d5
	 gLM3FGbK8tV0imIsFaVTLua+PNBXqUFJ+wxbfwFeJcjgvenLVdudqWG2oSmr7biFG4DHd
	 AKju8evgHuGg5upRf/vU/HFiT/KIYiLZ7NUyreOfWhGM2UmAi0W48l1opytm6f7KU0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:CC:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R+uHhLRy0XUhTTI8DWjs00+OifUex0PpSn7wnKXNYcY=;
	b=KS45E2rP969Zsc0CpxtzE+lqKcj3RSrv2pOJVDVoSAodqxUwgR/KFD8tNDSCMnl0oswM
	 CLIKGnx9kEJqQUswVDiz1BCDvnd5xTyDGJ4RncJi3/uR6Tf0cgFoOW0cyWtp84KB5ckHR
	 6lqkFs8GA83LobAQ7O/ni7dUiHQOzSkAGvTKCVjNP+jpaaXvj3ZP+rl9HnlFnEcvY1Ro6
	 b4lZWrRhFefkN9jbeJ3vR6K05egNWdzbgrL5WHHXwsbPQk7V1AapNENP403wD46Mn1RKA
	 VZreFJcwWt5BJPEWXed2SDxQciiGoxEmH+9sPjpSRib2HPihz/IFmJaL8nknzQPZ+5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AbNc4OZG;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=HmFn0BYz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003C7606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 04:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=AbNc4OZG;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=HmFn0BYz
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B81b3s2604719;
	Mon, 7 Dec 2026 22:37:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=R+uHhLRy0XUhTTI8DWjs00+OifUex0PpSn7wnKXNY
	cY=; b=AbNc4OZG7ByfTQmRUTTgm5xHLNofN5rZxV4E4fJURFBPSL+oSABYAAqmy
	LntCWvm8UKhQc5HuHW1qYVBxBBgYqMNIOpWALg/L3hNoxZ5USSbrEbCTpkpI9C45
	s/xH4AC8zNgQYz3BAlq6J/cb3rpx+s32PkN9LS4vIppo3bhpEVW5WcI+Mq/zYHXK
	AKG8mmuJHS+a9ZFjydgEp/OrNrWsvI/dcf6GGpCnCnUH6jMXTdhfehaU/2jGu5zr
	i38fufOt3aLicS5/fNQArMLxNiQAo5Us9ILfoHUlAdLLXyiSawGMhU0e8QTTsS3Q
	Gtvx/htABS5kw4QgEukPe0Gj0+r/A==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012048.outbound.protection.outlook.com [52.101.48.48])
	by m0384305.ppops.net (PPS) with ESMTPS id 4je8cw8qmx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 22:37:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h4du7vy1xbd3cjncwmnpFQoUdNuWEfB26C7xNdcfyM4me6bW4nVkXLnjFIfv8Nkq1LPjqpVJtknKWAxSNFsECVM3kXh3Ci7lyGqALfp0vLDM3YSEE7a0U4KsXgi5qUJ/Yj7rOmU7X18eff/xh/EKz6qyxQtCDd4F2adufTW2qlegkU/FVE2kpScPg3q8dOeLNREEEzq+QQKXF5sTCXACK3weCC9K3kVW6bd5uMbyOD1EHSUpkV0UPvqQSKS8v+gGlxGY4RymoReqUqzSBY5TO6YesszQ6t+UIqYAD42hAA467hlSQAZSqkuSLb/dbJrCVp7hVs38/z76xr96rbNetA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R+uHhLRy0XUhTTI8DWjs00+OifUex0PpSn7wnKXNYcY=;
 b=TUu6LbIj/dYgGXZVbJDO7tHxgJu3nK70DL/3Uq3lQ22BI6mEyIKzBbvVvvg1gd4wDSzj0O+CI/7Eglxc7WGIsa/agu6LCMuzCJTUUI5/VHRW+Dcvv1ej1CCbq+rG4ekwdvxOPLrSf35ABdB7SwINsDb90D8acE8FyIi4L51ZiDFX/+ACjYJf1UhbT7suHFe23qrru7ZbJW/hbJMk7N4n82udroXY5/B04mEXc4pZIpErgAy81G7EMGvsPWQKSHyTei4kQ4fGit3YWcprz5oufDbExD5JpiLM4zuO4CDZxaTDqZAHbQTtvYLiHTqh16QsnMZthOQarfQuBptFOocSYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+uHhLRy0XUhTTI8DWjs00+OifUex0PpSn7wnKXNYcY=;
 b=HmFn0BYz8ojKykhXeT93GfW2dwRuDT7T5kgCBu7Y5z5VnAEY8peF0sRbhgkgP0yiUlC+sx6UmIszSjYzGCw9Q0mKTyEky2E/HthQc5qpSJpljZJQS2u4D0QiSSoXd3YSASYOOPmcxurB4T6fhLmE7325vLiQq+W/UxVN/Q30/Xs=
Received: from DM6PR12CA0026.namprd12.prod.outlook.com (2603:10b6:5:1c0::47)
 by DS0PR10MB7091.namprd10.prod.outlook.com (2603:10b6:8:14d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:37:27 +0000
Received: from DS4PEPF000001C2.namprd21.prod.outlook.com
 (2603:10b6:5:1c0:cafe::a) by DM6PR12CA0026.outlook.office365.com
 (2603:10b6:5:1c0::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 04:37:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DS4PEPF000001C2.mail.protection.outlook.com (10.167.23.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Tue, 8 Dec 2026 04:37:26 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 22:36:44 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 22:36:44 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 22:36:44 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B84aeVn371679;
	Mon, 7 Dec 2026 22:36:40 -0600
Message-ID: <21303524-6682-4ebb-962e-7c058e918727@ti.com>
Date: Tue, 8 Dec 2026 10:06:39 +0530
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <mchehab@kernel.org>, <jai.luthra@linux.dev>,
        <detlev.casanova@collabora.com>, <hverkuil+cisco@kernel.org>,
        <sakari.ailus@linux.intel.com>, <richard.leitner@linux.dev>,
        <jackson.lee@chipsnmedia.com>, <linux-media@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devarsht@ti.com>,
        <vigneshr@ti.com>, <srk@ti.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report
 progress of capture
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
 <20261129132825.4031308-2-s-vadapalli@ti.com>
 <a531bccd7b36304f150d3c25cfc6f4fa74f2ccd9.camel@collabora.com>
 <265be1d1-317c-4831-b5c5-d59ffdd5630f@ti.com>
 <e09d4f47a10f9e94b9d01b4afad5336dd57e6316.camel@collabora.com>
 <d075c74a-a16e-4eac-8079-a9ffbfb7e613@ti.com>
 <b9c3da26f4875cb7c06a0ba31f56b8099cf654b3.camel@collabora.com>
 <af06ce60-e260-424f-b1b3-ead92210d2a6@ti.com>
 <ba9211c3-3e7f-4d24-b058-fc7a856e65d0@ti.com>
 <12e6ef742b2095192e53340d7c3d378af196e31b.camel@collabora.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <12e6ef742b2095192e53340d7c3d378af196e31b.camel@collabora.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C2:EE_|DS0PR10MB7091:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ec682bc-a407-4a51-45a6-08df54e4f5e4
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|5023799004|4143699003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|261021135927099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
 PWV5053xErjdpIqBHe2/gEiZiCcMrGOCkD69xLntc1KL51qykSe/65laBb+xXP5CwlIoPf4u/8zUIYFP0815M6e1siZqnfOhIB1AxlmsyIH++oEvfVzgTecuP0FncQT1UA9gAwX26WE18J1szB3JRky7frXbUZlHnefUenz/F4NO5CPW+CtAF/fS14OL4sGnSEP3Y9NcKjYao9kceXg699Jx/Grx6F5BpVMpEWEgJYddVCkSjtM6l5PEvaPgOT7J47aUuBhh2OUR/arnZNrMC8GxNDagArszu392hNLrcroR0n8/OJFavhaHQ1MLR7zG1U7W3CYdCo4t547T77tRmZJ3FAfeIVDtgZ7nkMzrCbG5onwoBeFe96AqfD2phE18t44JAjyMcGgo3zyCDFqMRbAXaOxn02dYD8JefmCIbzlA+SyKSRKauGbXGVFWdD7Yc72VsXppzZjkWQVU03I3uBxufQtKDc7j0p3Us0AH9fn7cmcHgZAyLzyQZIx3yWyI45pZ6OCAPA3VgzRGNSmrUJhLRMo+MZZZuWrBG7XkYQsWhRMM6C2mNefi3gxqLfbPnGmwoThNAw7BBgypVxwG+KB9EIbHp4+9BkcbjwdjrsrwGwN0IdtYB4S1y/MvNPIw2/SXvi04THABs/lqpJFAiwGPuyW20D+J6GM9Jt/h1oeUJ5VrNXKd3EaUr6BFJt7OL0EXAke8rpjWRw8cw9pwzA==
X-Forefront-Antispam-Report:
 CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(5023799004)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021135927099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 DYpHc5Ra0snNMknH/d/6Nj/LH11PDjwVISlKDxmceORISHC+oy+UHC1ETPiv0PYhQ1GDggHdhCIocFh2SKBNjZE7hJuXLBMmxKi5woz6+++Yb0ySTaNzEPZeTJ7uiEMgu6KQbAiIZzOUiiGyefUy+eFFAykGTPwE8qsbP896RFvh2QokyUSCo6tespELWkBOk05q99b1Zg8qGpLung33VEkGnp4OXYvMsnEPkNy7Zb/r9nvJ3meQRUSjYStEmQeKXd7/ETIqmSIP308hE435+igz9LWIhKkmzJPL/8q/kmmSWmXitjsSI04SJF7PpyR9LDEWQZr3h6hSORrKBfQzMsjHORhVbTxurFTNo4GjrG/WweceLc4xjDLsHo/AuCweUS9n80xyzm7woubcu1QfCJB3ZMcGNUTPnuEVqdAnv7SMhNtd6Z5K27NwDtmPybMj
X-Exchange-RoutingPolicyChecked:
	mrwTm/rFDmLwbtngJDa1QMZ2K4ogKehIzekUEaOFnrFr9LnZqIY8wLF23HiRuay20t6MLG9+Wml/uI+N9lLIaSxWtL/cXcSC/PSYHgZoR+ep5x+XjXGgNb7OtiM6VUt5ftcf2tTCLLEXY0g70WEIrrTzs5uISWq54mMle8dyJhAHEKANB+tPMpMDGr+ZufskUjprDET3ywmiGvr6voPBvM/rwCh0sNyiz6JqvcAxjBFc20IBiYsHB0xAJ03ztfbKTlGD0w2ZOvMgVMwFNLQBjwvd1N7BxusWPdVzhpmjLlL7yURvyLg8sD75+7NTIYVRb950UPVXzhp/07FQJmUwIA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:37:26.3594
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ec682bc-a407-4a51-45a6-08df54e4f5e4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C2.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7091
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX5bVvZKBA2W0V
 p4Sa3ihqo16U1lM5MeUXhjYID8Xbdq9ul2bq3/pnh2Z99nnSajQ9u1GpRIz8f1fnz+Rj8MsY5Sb
 2h9HKzx1JqXetaHYntz0XV6eXzHydc4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX6F0uPe+I7McD
 74bWi4EWE4GYpfQzIQ6Yhyht+Blbu3IIv1HcNjn9luY5M07lSMhpQhpZACMJrumw98991kMFkee
 jEVAVbytRCm0wzqWKvTCtBBzi5D8Ceh/kUDMabSTE9e/u6sEQB6CX7vgJWH8MOVO2OMwBDjfSXy
 iM0aakAsFdSyAZLCPx5JmKWifj+9vi3Pp6lx4DXWhUpjHHFM9L2vaZywdqO579kuKRvCo8lTHoD
 O+tVQoXuMasYD23TIzUuJE7NSkhVhcmi3iOB2WPv70lJkXn0O+keIbGahM117vKhM0qvCmsn0Ej
 dPbT9DL1/reLm2xpfkLJxk1idhwsqyIRVXC9F9XD/KSFvM6cDsxBEEetZNEM0BSla1MbuXe0WlG
 cMCe818mFwrj3m3kk6KXVTt6bV8yVJWifuwgzkij0IUPFhvGrEbDMyXmZDX19+MBMZwILO4ehah
 lQ3V1bElwF5noA+IIvw==
X-Proofpoint-ORIG-GUID: Sg8oGcQ9GZ2B8eal9Q_W8fxFFT2Le6bw
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b17898c cx=c_pps
 a=51LUNg6eRAGyxmNGkw1ZTQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=aF4si6kJlLOP5dtIObQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Sg8oGcQ9GZ2B8eal9Q_W8fxFFT2Le6bw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080018

Hello Nicolas,

On 12/7/26 7:28 PM, Nicolas Dufresne wrote:
> Hi Siddharth,
> 
> Le lundi 07 décembre 2026 à 18:27 +0530, Siddharth Vadapalli a écrit :
>>> I will spend time thinking about this approach and its suitability to the
>>> use-case being targeted. I shall get back once I have an implementation in
>>> mind. Thank you once again for your feedback.
>>
>> Is it acceptable to have a new IOCTL that allows userspace applications to
>> query the 'progress' of a capture? The driver shall still continue
>> servicing DMA interrupts for full-frame completions as it already does, but
>> it shall additionally allow userspace applications to check 'how much' of
>> the current buffer has been filled. With this, we no longer have a hrtimer
>> overhead and leave it to the applications as to how frequently they wish to
>> query and process the completed sub-frames. Please let me know your
>> thoughts on this approach.
> 
> In your feedback, you mention the kernel uses timer. Application have
> access to the same level of accuracy when using RT thread. So having the
> kernel do timer, and then the application poll on a counter driven by a
> timer seems inefficient when the application can just use timers directly.
> 
> Perhaps you want to extend a bit what this new design involves under the
> hood?

Yes, to clarify the new approach being proposed above no longer has 
hrtimers in the driver/kernel. Only the application shall use timers. I 
shall describe the new approach with an example below:

Assuming a 1280x720 resolution with 2 bytes per pixel at 30 FPS, the 
kernel/driver receives DMA Completion interrupts per-frame as it already 
does without this series. However, the kernel/driver is enhanced to support 
an IOCTL that lets an application find out the current status of DMA 
transfer progress.

If the application wishes to support sub-frames with each sub-frame being 
10 lines for example, the application does the following:
1. Each sub-frame is 10 lines i.e. 1280 * 10 * 2 bytes = 25,600 bytes
2. At 30 FPS i.e. every 33 milliseconds we expect the entire frame to be 
ready, so assuming a linear fill-rate, every 33/72 milliseconds we expect 
one sub-frame to be ready.
3. Application shall use the first full-frame received from the 
kernel/driver/v4l2 event queue to start a timer that calculates 33/72 
milliseconds ~ 460 microseconds
4. Every 460 microseconds, the application uses the IOCTL to check the 
number of bytes that have been transferred by the DMA until now for the 
specified frame (index / sequence).
5. The driver's IOCTL implementation shall use the dmaengine_tx_status() 
API to get the 'residue' from the 'struct dma_tx_state' structure filled in 
by the dmaengine_tx_status() API.
6. If the 'residue' number of bytes indicate that the next sub-frame is 
ready, the application consumes the data and starts processing that sub-frame.

Since this approach doesn't force a timer in the kernel/driver and leaves 
it to the application as to how frequently it wishes to query the status.

Kindly let me know if you have further questions regarding this approach.

Regards,
Siddharth.
