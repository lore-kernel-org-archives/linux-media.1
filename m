Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795958971;
	b=pZBY1RtNOiv5yJkofDeFCuf9k2K3Xeh2GQhql26+vOSrF+pfVyYvWjpcb1GcpB7e6H+/
	 oW0fS3I+9rvJhaaVc1xVOIgcG1vgG2KyGjWavb1I1rUZaWAp3uH4vLrroV9MembZ137go
	 JwboUUm/DLcmEvSFRKPmgUpXc9YTLF1NZCnvKyQL6WJhN7st6h5wPcVFKFvl7Z7+rpcST
	 0mk+MYQ7n6bb80bNnXE+NtVt2DxEVhpgbxSOQPqs7e+c8aavrEXFiWygTfLe/IwCNuvFv
	 Z6Q9YJP/f5p2WklS2Sg2cyIpbWwRpYGhPfiF3hMgdkq+IdIpQA2Yc66lBXFIhFcoB7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958971;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sH4o6xmxChQqyIuvhhDNN08huNIPs0WmTTurZlEE1eU=;
	b=AJEe2Nql/0Wt6ltUvS2pljvNELVxMnF02Natoiui/961gHUP+iOqB+/dvIENgUU+7cVk
	 6bFpFEsH8NPuL6vl6/PLzFc2j5CB1RfgIVP5oiNwqQbBOaxxe6X/cW0Hc7F95nP3EFRiF
	 QKeWCFC7RAljCKnm1O/RJxNeONJiD/3s19yuS/9JomekDAyeY/m8x17+3k/W8SUAi56zx
	 u38pKhzAtXyt8nTEJwyrAcvEbq7H3/fSN/vhcg3L3m/IPQuklRf5uKDVpDMGlWv+n+knI
	 nlLELI1cd8w3U3sCGWRBCqdPwH+dFWT4TTYbgUg0q1YOrGKvU/b3ON4nD207yK4L8MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LbW2sWnU;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SKzNg9SD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE826606A323
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 13:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE826606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LbW2sWnU;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SKzNg9SD
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6ATAL01g2889144;
	Sun, 29 Nov 2026 07:29:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=sH4o6xmxChQqyIuvhhDNN08huNIPs0WmTTurZlEE1
	eU=; b=LbW2sWnU1sbNDCibjhEAzwSrxVsSw834J+onoFulPODGq/fzEoZVHa5o/
	oHOGSjbisx3i1p8CNClbBpUt1PMYworU30/X/RKO38EZzp9MNgTcKxawD8KV5fz1
	f+LKa0hhC+sQWSlrtOR3lHXSIB0Psb7eInTRGoWBBJ3S7KEpvQUkhW1e2empxu2J
	Qfgi3NJsFFYMR7SMCXTe/9NbvLjyidRoGFINps5YewkkYcGeGpik5dxbYhctmbNM
	D/YfycsNpXt5k5LdJ/Y52aYGNy2xPU3IGbMVW6k2gxr8ljy+BiAht0PBSVSi3njP
	llTqL6zlt4BpWYFsSFCz7Gy7B0aKw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012068.outbound.protection.outlook.com [40.93.195.68])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j8gus8j3g-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 07:29:22 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AbkWspxy55CKd4os/G/BbhAr9TNMhsmpLea098fASAVA4sfdoevi+ZKd33W3yj8iKTz6VE/T9DZJ08G2r8cJnIx0+exGdR/87rsShQYKWrwYs0RjhEniaL7U47c8mzSnPjSUgRfT/cQ34yHGIf7xs/LPkC5Jcc+dLsbdQ93SxbunLY1tF0l1avF0oNNhtij3pnpVWI0/tn+ZXJ/iyItSKldXe0gIEH9E2EHEmuYdBcUA/B1VfMMrY2Z3fJOh3ygvKg1Xm1LdMAZloU8NThQzLl7phyPzkj/lAeUMmJRehG9SSjiZIPsDaGMU4ZpCtyzcHxYYGTAGRiHYLQ4OMCfq2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sH4o6xmxChQqyIuvhhDNN08huNIPs0WmTTurZlEE1eU=;
 b=MNaTuF27dzeBKPa8fbWJfue1pWVRlRYuFCsUXa2ljAVULu9uNbNg3Jx/Had4vMYoDwkMfZyZYsE9xpl6OsNy/tCOb+fCQOVZwrhwaFRnx+pDKukhMVAV7S+BOFU5Z8bDwLMMKrVt7tiGb/chiLwHtSGz6HnZ+85eYd+xA9yzS4ZvV04lnJ1TJ3efuqrzhNqvPeNqfw5uddkekrcSXOw6M15ZoVt62VX2UfbhBwhWxl1c+STpN514M94I4qq9ug18gcB3uHQhjveEPbZL7KNKeEy+iRyaa6UWiE1LOr4noHIUaZvaCMLsqIEgP1yC2IxEfONAzUwJSts8q7xH913oxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sH4o6xmxChQqyIuvhhDNN08huNIPs0WmTTurZlEE1eU=;
 b=SKzNg9SDexb9KjFzEBhhkzVD16uR4cL8Er1lqCTV0h4RXqg0OYwtH9zCERKk6qFbx+fSShRE6mmToCrx8VRAU7h91biWkD4k/yBwlxVVYGlKeLKewSKdmtBRzkXhX+ckyHmqMFPUoF9V4Q8qu/fNWrX+cl5fsY0l81O2Mf5/eE0=
Received: from BY3PR04CA0017.namprd04.prod.outlook.com (2603:10b6:a03:217::22)
 by MN6PR10MB8191.namprd10.prod.outlook.com (2603:10b6:208:4f9::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 13:29:16 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:217:cafe::75) by BY3PR04CA0017.outlook.office365.com
 (2603:10b6:a03:217::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 13:29:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 13:29:14 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:43 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 29 Nov 2026 07:28:43 -0600
Received: from toolbx.dhcp.ti.com (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6ATDSQVr2337407;
	Sun, 29 Nov 2026 07:28:39 -0600
From: Siddharth Vadapalli <s-vadapalli@ti.com>
To: <mchehab@kernel.org>, <jai.luthra@linux.dev>,
        <nicolas.dufresne@collabora.com>, <detlev.casanova@collabora.com>,
        <hverkuil+cisco@kernel.org>, <sakari.ailus@linux.intel.com>,
        <richard.leitner@linux.dev>, <jackson.lee@chipsnmedia.com>
CC: <linux-media@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        <devarsht@ti.com>, <vigneshr@ti.com>, <srk@ti.com>,
        <s-vadapalli@ti.com>
Subject: [PATCH 3/3] media: ti: j721e-csi2rx: Generate capture-progress events for sub-frames
Date: Sun, 29 Nov 2026 18:58:17 +0530
Message-ID: <20261129132825.4031308-4-s-vadapalli@ti.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129132825.4031308-1-s-vadapalli@ti.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|MN6PR10MB8191:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e3904bf-d316-49b5-a6c8-08df4e1cc314
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|4022899009|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021135927099003|261022115727099003|261022113327099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
 4YiL7pdwM97mgXytReIeKAJljAJ8Xbyrw25VgC2SIa/2O5X51b8vyG0NKaXgdDGOSQcLBTtuIUN/DxdM9itx/FTLBK5aWlAdx4zkLuvTFIEok6dUbs0C9uD7h0TwO76w3QtIw235P15zzT3VgJIkaIYyLM+fxJQRDaqzUx4qkdRtWW368pEDUx+Sx3+dyyUHZu4zDGhPBAcRvaUJ9guKj32hF6QoMXvv+MhtYEJRjgvfGA3tBvbhYum4HFORjGYm1uc9NPRb/yE5065Z5BtCG3/PZHvZWZ5+nMmsQJRMdGBmJE+KXfi6aG4x7OPiK1+ilynad6IcTASXP+gDb7xCbsmtOId+QOayzqaFb5ArXSRoB9nl9SoUqC7LWu4sxJmPTw3qENCYaOL9BpmMAGkEa9GmENPzToRMC6KzPB/gIoO2XFgNicq/pQykw/VTJnX88aSR5KELWvQRn0xAjxATKVPcvLwet+t+y2yK5/9PUloB/LVDl/Fp/0oJL1zP0o1JsbZ5UE0PWqyFhS0zpNY+c3dmYYjY2UzoxFqHx2dwil13lUYlpx5OnIeE1jMZ92U2lSs2g0YYPVea/wD5cJK08Ku4065voWTBj89/2GtcCwc3vaGEaZ8aoK9AZ2cojoR0m5DVqfAD9ImgL06oYY4xlacN5UUureEBLHb7ZCW95LZfFC2Ud1VWXM8CUaj9uGTpjFDj/SKUlcsgj18HbIV8Jg==
X-Forefront-Antispam-Report:
 CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(4022899009)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261022115727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 RLBrKjx6p8BlDA3TMaErodE1BR5XQnLKzE0efGRSMgD1++aipjGDtGa9xWBWByG3z9s0De0J3bn264hEUKB25/KI7TYFG02+I+lU7Yb8hXqKLAuliD2pSEp+hL55RsoB/hpsTRVG+oIPdI95Ps+kt97C5DzRrcxMnQrp/6/mMKzakTGls0jFaOBdycQaXEtE7sbgAm9CXMEDl5oMnaKoAokX6/+IXfiL/nKSk5QpM+N43Zz5LjnVMhu1D3/QEuvflTtoJiYQwaJWTUA2CUViACnT7K5GCxOQCfoRsS6d0qGSX/bkR6DtpCBPRhs2QadQiKLFY6a42RgeH5rPDy66CztBrztDDEQJfIAtbqK4/iOcRJV5osdpeEjMgUe8accXnjgcLTBmdP2JjtkMmfZJOI6+q1EbZm8U0mDDq5oa6IkuUBWz0nswYule/yDBW3tf
X-Exchange-RoutingPolicyChecked:
	LK8ICDbBEwHbcu/LNDZPtXzn0JuBTdCkRHPL26QeQiRG4jBFJDNuK+qRBuUZuWtuWjmID7SC5E2Kca3vGkGbjMm3FBYqkWdcjZuzWShE+en04EoCRgnAkIDjsJ39avc8Ay2HAA2GqVHsBH6wTcTc/gOeQketMnCdmDteOf5CEyHJ3A7AwhNlAHtZW/fuTVBNxEJ9nk6KS9tJ5If2f21Pr2MViiaY1UgzH2jd742JOFO+vkf2508OooAlrJLHL7UVeyNkK7D/mMCVRAL+YOjpW3NUIQ2nm2eB8GPUvYoTVOnk+SoLgECnKcXzeB7cHrbVgM5nTaytlo6fRSxluGm4Pw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:29:14.7596
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e3904bf-d316-49b5-a6c8-08df4e1cc314
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB8191
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfXzl94whP0kS1o
 lrYdxelwYRaI60ccmhUY/el/XPYA+naUGm7awKt+kl/q2DbphKe9rcB4whMKUHk1KxePW+lu4uI
 SLzoiE//tW8o0Ri/IaOTAlkbthP2M1M=
X-Proofpoint-GUID: BvPCOMAx-SsvBBtJYPoTdPlo32WbM_vv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfX+yO8qmT1YMSF
 j4oKimuBLfn50G/DRNTyDqpPCn7uWrUtV2hi7BDPBEOXi8uXMDFcc1mlV0JCBlu8d+yyDt3lP0Z
 7DkhEt9FHev2wmOHbrR5Jeq0nmz8OrXvGS5q+RhQ/28D99eQlhfBmFrXXiDJ2lMeAfTRnzBL2Im
 EYrzVNrOeA+dQsjTARGjspGXwkmstmLefha1OJif2JsMNju3WqENylj3GgmIkbx9j/vakeOXqRC
 Q76w7nc/IP2lxuiyuAO+ep3B0mA3Lc4FdVS9xIXfmIfgD7DOZarQmUJjfCqLqHfU9UcUsIX8jZ3
 fLxTUTflYPsHJYVb6N4gglQSZ7o8BEZdiWVmiZjlxcPiab5QHBdojy/aVDhTo9QpWK0L7MUQ3lK
 pffHPborRtKlmO6Kkz2G0i2p2W/6epfGlH+mwrDRrW5GHDVbDfX779e93peHiuPkP+0qvL3Xtar
 G1BjqUz4UaPpxefuAhg==
X-Authority-Analysis: v=2.4 cv=a66lZkSF c=1 sm=1 tr=0 ts=6b0c28b2 cx=c_pps
 a=VErjObUdaCniAoRVWXewiA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=z9xlWegauEVjbDzWf_UA:9
X-Proofpoint-ORIG-GUID: BvPCOMAx-SsvBBtJYPoTdPlo32WbM_vv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290053

A capture buffer is only returned to userspace once the whole frame has
been captured. For low latency use-cases, generate capture-progress events
(V4L2_EVENT_BUF_PROGRESS) to allow userspace applications to consume and
start processing sub-frames.

Since a single DMA descriptor is associated with an entire video frame,
completion of descriptors queued to DMA cannot be an indicator of the
readiness of sub-frames. Hence, use the standard dmaengine_tx_status()
dmaengine API to query progress of the capture. Additionally, use the
High Resolution Timers in Linux to trigger the query periodically.

The number of lines in a sub-frame for which the capture-progress event
has to be generated is set using V4L2_CID_BUF_PROGRESS_SIZE. If number
of lines is set to '0', the capture-progress event is disabled. For a
valid value of the number of lines in a sub-frame, the event is generated.
Similarly, the interval at which the capture-progress has to be sampled
is set using V4L2_CID_BUF_PROGRESS_INTERVAL, which is limited to a minimum
of 100 microseconds to bound the CPU load that userspace can cause.

The parameters are sampled at the start and cannot be modified in the
middle of streaming. They can however be modified when streaming is not in
progress.

Signed-off-by: Siddharth Vadapalli <s-vadapalli@ti.com>
---
 .../platform/ti/j721e-csi2rx/j721e-csi2rx.c   | 251 +++++++++++++++++-
 1 file changed, 246 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c b/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
index ba7abb723da6..79d2118301fe 100644
--- a/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
+++ b/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
@@ -10,6 +10,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/dmaengine.h>
+#include <linux/hrtimer.h>
 #include <linux/module.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
@@ -18,7 +19,9 @@
 
 #include <media/cadence/cdns-csi2rx.h>
 #include <media/mipi-csi2.h>
+#include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
+#include <media/v4l2-event.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mc.h>
 #include <media/videobuf2-dma-contig.h>
@@ -66,6 +69,11 @@
 
 #define CSI2RX_BRIDGE_SOURCE_PAD	1
 
+#define TI_CSI2RX_PROGRESS_EVENTS		32
+#define TI_CSI2RX_PROGRESS_INTERVAL_MIN	100
+#define TI_CSI2RX_PROGRESS_INTERVAL_MAX	5000
+#define TI_CSI2RX_PROGRESS_INTERVAL_DEF	200
+
 struct ti_csi2rx_fmt {
 	u32				fourcc;	/* Four character code. */
 	u32				code;	/* Mbus code. */
@@ -79,6 +87,7 @@ struct ti_csi2rx_buffer {
 	struct vb2_v4l2_buffer		vb;
 	struct list_head		list;
 	struct ti_csi2rx_ctx		*ctx;
+	dma_cookie_t			cookie;
 };
 
 enum ti_csi2rx_dma_state {
@@ -100,6 +109,16 @@ struct ti_csi2rx_dma {
 	struct list_head		submitted;
 };
 
+struct ti_csi2rx_progress {
+	struct hrtimer			timer;
+	ktime_t				period;
+	u32				lines;
+	struct ti_csi2rx_buffer		*cur;
+	u32				last;
+	u32				base;
+	bool				have_base;
+};
+
 struct ti_csi2rx_dev;
 
 struct ti_csi2rx_ctx {
@@ -109,6 +128,10 @@ struct ti_csi2rx_ctx {
 	struct mutex			mutex; /* To serialize ioctls. */
 	struct v4l2_format		v_fmt;
 	struct ti_csi2rx_dma		dma;
+	struct ti_csi2rx_progress	progress;
+	struct v4l2_ctrl_handler	ctrl_hdl;
+	struct v4l2_ctrl		*ctrl_progress_size;
+	struct v4l2_ctrl		*ctrl_progress_interval;
 	struct media_pad		pad;
 	struct completion		drain_complete;
 	u32				sequence;
@@ -427,6 +450,20 @@ static int ti_csi2rx_enum_framesizes(struct file *file, void *fh,
 	return 0;
 }
 
+static int ti_csi2rx_subscribe_event(struct v4l2_fh *fh,
+				     const struct v4l2_event_subscription *sub)
+{
+	switch (sub->type) {
+	case V4L2_EVENT_CTRL:
+		return v4l2_ctrl_subscribe_event(fh, sub);
+	case V4L2_EVENT_BUF_PROGRESS:
+		return v4l2_event_subscribe(fh, sub, TI_CSI2RX_PROGRESS_EVENTS,
+					    NULL);
+	default:
+		return -EINVAL;
+	}
+}
+
 static const struct v4l2_ioctl_ops csi_ioctl_ops = {
 	.vidioc_querycap      = ti_csi2rx_querycap,
 	.vidioc_enum_fmt_vid_cap = ti_csi2rx_enum_fmt_vid_cap,
@@ -443,6 +480,8 @@ static const struct v4l2_ioctl_ops csi_ioctl_ops = {
 	.vidioc_expbuf        = vb2_ioctl_expbuf,
 	.vidioc_streamon      = vb2_ioctl_streamon,
 	.vidioc_streamoff     = vb2_ioctl_streamoff,
+	.vidioc_subscribe_event = ti_csi2rx_subscribe_event,
+	.vidioc_unsubscribe_event = v4l2_event_unsubscribe,
 };
 
 static const struct v4l2_file_operations csi_fops = {
@@ -728,6 +767,157 @@ static int ti_csi2rx_dma_submit_pending(struct ti_csi2rx_ctx *ctx)
 	return ret;
 }
 
+static void ti_csi2rx_progress_event(struct ti_csi2rx_buffer *buf,
+				     struct ti_csi2rx_ctx *ctx, u32 sequence,
+				     u32 bytesused)
+{
+	struct v4l2_event ev = {
+		.type = V4L2_EVENT_BUF_PROGRESS,
+		.u.buf_progress = {
+			.index = buf->vb.vb2_buf.index,
+			.sequence = sequence,
+			.bytesused = bytesused,
+		},
+	};
+
+	v4l2_event_queue(&ctx->vdev, &ev);
+}
+
+static void ti_csi2rx_progress_sample(struct ti_csi2rx_ctx *ctx,
+				      struct ti_csi2rx_buffer *buf)
+{
+	struct ti_csi2rx_progress *prog = &ctx->progress;
+	struct v4l2_pix_format *pix = &ctx->v_fmt.fmt.pix;
+	struct dma_tx_state st = { };
+	u32 bytes, lines;
+
+	if (buf != prog->cur) {
+		prog->cur = buf;
+		prog->last = 0;
+		prog->have_base = false;
+	}
+
+	if (dmaengine_tx_status(ctx->dma.chan, buf->cookie, &st) !=
+	    DMA_IN_PROGRESS)
+		return;
+
+	if (st.residue > pix->sizeimage)
+		return;
+
+	if (!prog->have_base) {
+		prog->base = st.residue;
+		prog->have_base = true;
+	}
+
+	bytes = (prog->base + pix->sizeimage - st.residue) % pix->sizeimage;
+
+	lines = bytes / pix->bytesperline;
+	lines -= lines % prog->lines;
+	if (lines <= prog->last || lines >= pix->height)
+		return;
+
+	prog->last = lines;
+	ti_csi2rx_progress_event(buf, ctx, ctx->sequence,
+				 lines * pix->bytesperline);
+}
+
+static enum hrtimer_restart ti_csi2rx_progress_timer(struct hrtimer *timer)
+{
+	struct ti_csi2rx_ctx *ctx = container_of(timer, struct ti_csi2rx_ctx,
+						 progress.timer);
+	struct ti_csi2rx_dma *dma = &ctx->dma;
+	struct ti_csi2rx_buffer *buf;
+	unsigned long flags;
+
+	spin_lock_irqsave(&dma->lock, flags);
+
+	buf = list_first_entry_or_null(&dma->submitted,
+				       struct ti_csi2rx_buffer, list);
+	if (buf && dma->state == TI_CSI2RX_DMA_ACTIVE && ctx->progress.lines)
+		ti_csi2rx_progress_sample(ctx, buf);
+
+	spin_unlock_irqrestore(&dma->lock, flags);
+
+	hrtimer_forward_now(timer, ctx->progress.period);
+
+	return HRTIMER_RESTART;
+}
+
+static void ti_csi2rx_progress_start(struct ti_csi2rx_ctx *ctx)
+{
+	struct ti_csi2rx_progress *prog = &ctx->progress;
+	u32 lines, interval;
+	unsigned long flags;
+
+	v4l2_ctrl_grab(ctx->ctrl_progress_size, true);
+	v4l2_ctrl_grab(ctx->ctrl_progress_interval, true);
+
+	lines = v4l2_ctrl_g_ctrl(ctx->ctrl_progress_size);
+	interval = v4l2_ctrl_g_ctrl(ctx->ctrl_progress_interval);
+
+	if (!lines)
+		return;
+
+	prog->period = ns_to_ktime((u64)interval * NSEC_PER_USEC);
+
+	spin_lock_irqsave(&ctx->dma.lock, flags);
+	prog->lines = lines;
+	prog->cur = NULL;
+	spin_unlock_irqrestore(&ctx->dma.lock, flags);
+
+	hrtimer_start(&prog->timer, prog->period, HRTIMER_MODE_REL_SOFT);
+}
+
+static void ti_csi2rx_progress_pause(struct ti_csi2rx_ctx *ctx)
+{
+	struct ti_csi2rx_progress *prog = &ctx->progress;
+	unsigned long flags;
+
+	hrtimer_cancel(&prog->timer);
+
+	spin_lock_irqsave(&ctx->dma.lock, flags);
+	prog->cur = NULL;
+	spin_unlock_irqrestore(&ctx->dma.lock, flags);
+}
+
+static void ti_csi2rx_progress_resume(struct ti_csi2rx_ctx *ctx)
+{
+	struct ti_csi2rx_progress *prog = &ctx->progress;
+	unsigned long flags;
+
+	spin_lock_irqsave(&ctx->dma.lock, flags);
+	if (prog->lines)
+		hrtimer_start(&prog->timer, prog->period,
+			      HRTIMER_MODE_REL_SOFT);
+	spin_unlock_irqrestore(&ctx->dma.lock, flags);
+}
+
+static void ti_csi2rx_progress_stop(struct ti_csi2rx_ctx *ctx)
+{
+	struct ti_csi2rx_progress *prog = &ctx->progress;
+	unsigned long flags;
+
+	spin_lock_irqsave(&ctx->dma.lock, flags);
+	prog->lines = 0;
+	prog->cur = NULL;
+	spin_unlock_irqrestore(&ctx->dma.lock, flags);
+
+	hrtimer_cancel(&prog->timer);
+
+	v4l2_ctrl_grab(ctx->ctrl_progress_size, false);
+	v4l2_ctrl_grab(ctx->ctrl_progress_interval, false);
+}
+
+static void ti_csi2rx_progress_done(struct ti_csi2rx_ctx *ctx,
+				    struct ti_csi2rx_buffer *buf)
+{
+	if (!ctx->progress.lines)
+		return;
+
+	ti_csi2rx_progress_event(buf, ctx, buf->vb.sequence,
+				 ctx->v_fmt.fmt.pix.sizeimage);
+}
+
 static void ti_csi2rx_dma_callback(void *param)
 {
 	struct ti_csi2rx_buffer *buf = param;
@@ -735,21 +925,23 @@ static void ti_csi2rx_dma_callback(void *param)
 	struct ti_csi2rx_dma *dma = &ctx->dma;
 	unsigned long flags;
 
+	spin_lock_irqsave(&dma->lock, flags);
+
+	WARN_ON(!list_is_first(&buf->list, &dma->submitted));
+
 	/*
 	 * TODO: Derive the sequence number from the CSI2RX frame number
 	 * hardware monitor registers.
 	 */
 	buf->vb.vb2_buf.timestamp = ktime_get_ns();
 	buf->vb.sequence = ctx->sequence++;
-
-	spin_lock_irqsave(&dma->lock, flags);
-
-	WARN_ON(!list_is_first(&buf->list, &dma->submitted));
+	ctx->progress.cur = NULL;
 
 	if (dma->state == TI_CSI2RX_DMA_DRAINING) {
 		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
 		dma->state = TI_CSI2RX_DMA_ACTIVE;
 	} else {
+		ti_csi2rx_progress_done(ctx, buf);
 		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
 	}
 
@@ -790,6 +982,8 @@ static int ti_csi2rx_start_dma(struct ti_csi2rx_ctx *ctx,
 	if (ret)
 		return ret;
 
+	buf->cookie = cookie;
+
 	dma_async_issue_pending(ctx->dma.chan);
 
 	return 0;
@@ -1013,6 +1207,8 @@ static int ti_csi2rx_start_streaming(struct vb2_queue *vq, unsigned int count)
 	if (ret)
 		goto err_dma;
 
+	ti_csi2rx_progress_start(ctx);
+
 	return 0;
 
 err_dma:
@@ -1033,6 +1229,8 @@ static void ti_csi2rx_stop_streaming(struct vb2_queue *vq)
 	struct ti_csi2rx_dev *csi = ctx->csi;
 	int ret;
 
+	ti_csi2rx_progress_stop(ctx);
+
 	video_device_pipeline_stop(&ctx->vdev);
 
 	ret = v4l2_subdev_disable_streams(&csi->subdev,
@@ -1297,6 +1495,8 @@ static void ti_csi2rx_cleanup_ctx(struct ti_csi2rx_ctx *ctx)
 
 	video_unregister_device(&ctx->vdev);
 
+	v4l2_ctrl_handler_free(&ctx->ctrl_hdl);
+
 	mutex_destroy(&ctx->mutex);
 }
 
@@ -1480,6 +1680,33 @@ static int ti_csi2rx_v4l2_init(struct ti_csi2rx_dev *csi)
 	return ret;
 }
 
+static int ti_csi2rx_init_ctrls(struct ti_csi2rx_ctx *ctx)
+{
+	struct v4l2_ctrl_handler *hdl = &ctx->ctrl_hdl;
+
+	v4l2_ctrl_handler_init(hdl, 2);
+
+	ctx->ctrl_progress_size = v4l2_ctrl_new_std(hdl, NULL,
+						    V4L2_CID_BUF_PROGRESS_SIZE,
+						    0, MAX_HEIGHT_LINES, 1, 0);
+	ctx->ctrl_progress_interval =
+		v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_BUF_PROGRESS_INTERVAL,
+				  TI_CSI2RX_PROGRESS_INTERVAL_MIN,
+				  TI_CSI2RX_PROGRESS_INTERVAL_MAX, 1,
+				  TI_CSI2RX_PROGRESS_INTERVAL_DEF);
+
+	if (hdl->error) {
+		int ret = hdl->error;
+
+		v4l2_ctrl_handler_free(hdl);
+		return ret;
+	}
+
+	ctx->vdev.ctrl_handler = hdl;
+
+	return 0;
+}
+
 static int ti_csi2rx_init_ctx(struct ti_csi2rx_ctx *ctx)
 {
 	struct ti_csi2rx_dev *csi = ctx->csi;
@@ -1526,11 +1753,17 @@ static int ti_csi2rx_init_ctx(struct ti_csi2rx_ctx *ctx)
 	INIT_LIST_HEAD(&ctx->dma.submitted);
 	spin_lock_init(&ctx->dma.lock);
 	ctx->dma.state = TI_CSI2RX_DMA_STOPPED;
+	hrtimer_setup(&ctx->progress.timer, ti_csi2rx_progress_timer,
+		      CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 
-	ret = ti_csi2rx_init_dma(ctx);
+	ret = ti_csi2rx_init_ctrls(ctx);
 	if (ret)
 		return ret;
 
+	ret = ti_csi2rx_init_dma(ctx);
+	if (ret)
+		goto cleanup_ctrls;
+
 	ret = ti_csi2rx_init_vb2q(ctx);
 	if (ret)
 		goto cleanup_dma;
@@ -1539,6 +1772,8 @@ static int ti_csi2rx_init_ctx(struct ti_csi2rx_ctx *ctx)
 
 cleanup_dma:
 	dma_release_channel(ctx->dma.chan);
+cleanup_ctrls:
+	v4l2_ctrl_handler_free(&ctx->ctrl_hdl);
 	return ret;
 }
 
@@ -1597,6 +1832,8 @@ static int ti_csi2rx_suspend(struct device *dev)
 		spin_unlock_irqrestore(&dma->lock, flags);
 
 		if (state != TI_CSI2RX_DMA_STOPPED) {
+			ti_csi2rx_progress_pause(ctx);
+
 			/* Disable source */
 			ret = v4l2_subdev_disable_streams(&csi->subdev,
 							  TI_CSI2RX_PAD_FIRST_SOURCE + ctx->idx,
@@ -1643,6 +1880,8 @@ static int ti_csi2rx_resume(struct device *dev)
 		dma = &ctx->dma;
 		spin_lock_irqsave(&dma->lock, flags);
 		if (dma->state != TI_CSI2RX_DMA_STOPPED) {
+			ctx->progress.cur = NULL;
+
 			/* Re-submit all previously submitted buffers to DMA */
 			list_for_each_entry(buf, &ctx->dma.submitted, list) {
 				ti_csi2rx_start_dma(ctx, buf);
@@ -1657,6 +1896,8 @@ static int ti_csi2rx_resume(struct device *dev)
 							 BIT(0));
 			if (ret)
 				dev_err(ctx->csi->dev, "Failed to start subdev\n");
+
+			ti_csi2rx_progress_resume(ctx);
 		} else {
 			spin_unlock_irqrestore(&dma->lock, flags);
 		}
-- 
2.56.0

