Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798013707;
	b=e+uXt22I8iBIlHdklV1FLeJsn/mxzdvkKg3ladQI27Fx1AIFq+sNSEWX7dBWMSrV7fW7
	 JxnWaVLWZq7yfrPOFlaGyTQ5Zp/01aXohzZ1qWx/aH6Z5vElNwQacdMQjg8ZEcK3HURRp
	 P3tgc4nHMsSga9ptrg1NYGE8lJVIVPWOi3E8k9wMEem6pMLEsAEvfrK/qFgOf2eppQBgr
	 NBOwndimS+wo9nKJlGu5n8ouOYP15eL5rz2x+v/3Hhz2dW2y6KkxfqHqU9TM0xMATq4jv
	 zJYGyqDV0lU48SmLPuNM1HofnnppOv7Wu3w20bNQqBIUKBB6O7bKIO4pRuipzPT+dFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o62ppgtzRNq1NTE+PvvPRU8+0nN96PyTPluKRCYod74=;
	b=omWOH1TD8jaTfZkwdfQ05Ug1yQ9kX8+F/Y+Q2yMBkpYRJ02OEgHy4FoC9JKulVhOpl/C
	 HDSan3Im+EjkN4bnoIdBnrfZWRglueu5zkRBmsHQK/Sc1zG4oJexTctSWH6BVdbDMYp1C
	 5CAL9cXFyrUR1qprPTJw0v5TiCPhUGNACYZW8m1pOJDQ+QROKned3XogZB9tnJDAgAprq
	 TEgTZEPak8gnsoPS1fCD8aYtYZfhVW0CyBTHG1qQkcWoftZwRi5vLTIh7UPSnkpmgvDxt
	 iwdPFa8Po77t6l5WgO9pQqEp8Cx62GrW+Uj3QIGS902OZ52etwR/FV8EKri4VlgoNzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PfQoz4U7;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DNinz0gR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A823606A31A;
	Wed, 23 Dec 2026 08:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A823606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PfQoz4U7;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DNinz0gR
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BN7omJK3716694;
	Wed, 23 Dec 2026 02:14:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=o62ppgtzRNq1NTE+PvvPRU8+0nN96PyTPluKRCYod
	74=; b=PfQoz4U7joF6IKFUKTrp0Y802AW5pY/Td5fnme5ZkzH0IxhJ/yxdfjXL2
	df0hgFBjVoAl0JBoNrI6ShtD5xlbFW6t1AJYYCkfr9ekyTQm1LNngrxWcUPqIua+
	ecb69P4wckk1IkEqAmo+xQx0ZOQ5SUT9/zAtAyb3pRAy9pwgQTXfZ1vpDWlpGAJ0
	2RrDakASNvvtbliCQPHERLhvaZq8P5JH0L/bvfnvet/BdqyCBSt+JdipYrfHRBYC
	HIkSOQGWT8YA9Es7ZXzCpRfg5JTAQrEfgz0FDA1A/hWqW45JqXgf5LHh1GWbpJCP
	CKfUtIagBqWzfvPNHUILs7zW6r1qw==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012028.outbound.protection.outlook.com [52.101.53.28])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jr1yu2f7q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 02:14:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X09dXMEZyY2CE/lCSS7QLg5mTK7gqdSRuutqhnoN+0Ub+QHihtLRWaANE28fgCk+jt/bFjR3fT/8C4SfBfHoSvbxhpuiplUiA8XLb/vDNhSSnGFcL7G1pPDYdCuSzhmrd8sPWLeN9G4TgjFYZKeqSY0MdNUlRShrEUpiCvY7Svz4zoVhDQbWheUPwGGigrfJMpwEqJs3EodVi/4/FOx5ygaEN0wVuCeNV4OS6G8a2A2UBYBfnzytTyXNVbFyIzF5GQ/gzkwszfs8f9WCXDdssjNh+n6MpEOkNwtmSuCR2WS/rVLVXjRV/i/fHddvYvbpmZJokKugpy5q9OUxqn3Hnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o62ppgtzRNq1NTE+PvvPRU8+0nN96PyTPluKRCYod74=;
 b=ExZatSwBTwH7tMjc4787PdvfBMETLmZWSNduzRTrtRr7Lj3AUolejH6qbit5LWNYfHdRxLO4fy2fge4Qnvq2UfHcdQzPrY5ZPFoeBOkMEuit1MeJqD7Z3zQZRvjEv296RZRb4+OpHvvQhx1FY0VinA+wrIgcg7VNMl7dmwURRUPNFPJt1nL2BT3AkC0ZK6gI23ybMZrZgY9aLCrCCNtMzoU4AVOEnuDiSmgBBM9eZv9zFIuMUEVv1IuLdIVu4rH8S2Xc8coKl3VKdbpbj08d6oAsIJnJgwdOkn0Af/fe6O8gosMwb/fEeyYuDqbAMqdqFutUeMb0MFTZDjpFKWAo7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o62ppgtzRNq1NTE+PvvPRU8+0nN96PyTPluKRCYod74=;
 b=DNinz0gRMj4CqGwFxan3L8c8a+iIxs3bpGksLBRAn4EeyLgbeiyqAuPSLMXyiBaxZZx9S8kKNacKBObEHJP6P6+xv3SRyr4Yh5Ahu0UuwQ1A7bveVGb3BDFJmZ1QzGzjy8qaSagirauOzTB6WDMFQ5qsei+XiSMgQniXnwXIHig=
Received: from CH5P220CA0013.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::27)
 by DS0PR10MB6893.namprd10.prod.outlook.com (2603:10b6:8:135::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 23 Dec
 2026 08:14:51 +0000
Received: from DM3PEPF000265B4.namprd02.prod.outlook.com
 (2603:10b6:610:1ef:cafe::5c) by CH5P220CA0013.outlook.office365.com
 (2603:10b6:610:1ef::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 08:14:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265B4.mail.protection.outlook.com (10.167.23.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:14:49 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 02:14:11 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 02:14:11 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 23 Dec 2026 02:14:11 -0600
Received: from [10.24.51.219] (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BN8E9LT1548098;
	Wed, 23 Dec 2026 02:14:10 -0600
Message-ID: <ab088a98-ff19-449a-8451-e2d6144e92bd@ti.com>
Date: Wed, 23 Dec 2026 13:44:09 +0530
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
Subject: Re: [PATCH] media: ti: cal: use devm regmap for camerrx fallback
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
CC: <mchehab@kernel.org>, <linux-media@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
References: <1795076099145-7-3a724bd9@mail.zgclab.edu.cn>
Content-Language: en-US
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
In-Reply-To: <1795076099145-7-3a724bd9@mail.zgclab.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B4:EE_|DS0PR10MB6893:EE_
X-MS-Office365-Filtering-Correlation-Id: 143c9e64-4b16-4676-0c98-08df60ccd07c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|36860700016|82310400026|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|261028144727099003|6133799003|5023799004|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	FWLWKTpQ7nr1RvbsVqZON/QNOZl+4E5MZlFpZzmnQyxaxhw7xUl8HmNty7IoxDBmFmnMC4E3sMdHWGEW4MBCH0eoDYSs9TEjvlfVVdl85DR4/OU9678q5DE2uAof2c3JdfbjdqTpf9I92f5oHWaeFTDjphhmMrLfs6CI/OHonYlRZmPT+JJnrNdZZL5U1+D2wCmw0mu9tPgMXbX1GIoBXuydwrywycAs0BuFAEXiBSffiQzdzDqa7nVoFg4vUj/kKZ28751W7JpkkgdZI3AVGjhkSin5C7zeNQ7sL1FeJHzk+9ks7aviQ4g+OaHoJV4OVD+LcZKK4VEyS0ARG1DUyqGFRrEzT4Ah4ixFaGIg4bit7EtSPD0oecVhHhGgNqUQtURVG9Uuk7MZLN9Bp3YzvyYZsqxBICA8qa3PFkw9T8UsvJOKf9yjnGjNTLmafsOFnkG7kK+6QDNNRqWmhzNSdn29LUxpF1H05n2ReXEKMPfUylvXPQjRuIkC7ulwEfFy9M0KJ82kgItek/L5T4vQcmhTjGKCGSJ4R/VG5nl4Pp/qGyfhYWVKFrkyn2oyA2BR1x2JH34hkRIZtq3gpYg8/MyDLluuaDbhdcO9bUm4A3h0esmc6TQTCt3kJSxPLEV+ICgdxANkQVKlE3KijypylJ0YR1jJncot9Sjjyl9SD8AeF3iXUOpYPXjNTZCDjuDKz3O6M06J+9FqUQeX5NJNgg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003)(5023799004)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dH7s7puv8/I++uCaU6EUhfnYYzpATnXpR95nx3cA8djlTNNaixXP4CFKHjcu3biowdlSWP656pBBOzxeE0DxJu/AVJAfDRHvpIHHpT5FPDYdKoJdS+FICSFdd+E3wgAYeYtAvvUqKyGQCRGbF/dEkRcSB19aV6cNO3XlKhiTU90Z7MZTSos5ZC8W45cb5/hvNkmARZZDGnBjNnjaMD5nQFNWOWEg0FNQ8pzAURMFuhr09vq5lfQkk9mluW33XnkLq9fl8q5qpMf0It1VmChFJ4vR42UF2Kog6cm+QwLQ46Jrb38N4Uy2O+qGEjFqGMByNnH/8IIkkuEPFQqM1FWU9U+CZ8NIkT4LC1ecfkkUgkqMDP8wo/DcnqoPCVgui9sAFW4l+1Q7f8CtN6Neg45w0wDTbqznJmYeAofkGF49CGjHZnFVyd3kMHcb+EK4+Fm7
X-Exchange-RoutingPolicyChecked:
	ZNocEUanS/GvRyrKZe2H0+OY2PbilDj9CFDQZcQqSoWDzHlA8xkG1DJy9hXiKy3TMeiz8LW63N+U3tCSrqBee4fOeWkwSiCn/wxjw832y7N7KHIn+e4yz0t62mJ7llo4ziTd2T0Kyz0B0yPSOBDjLgfqdrtmvJcrJEW0ErFI6aj3xIzrg09FUNWDN+v2BCp+bsEWiAzOAZAkLTV7tGc35weDLa7Rz2g1YG24jfdjwW1WEtbI2A1obtaPcxoMpmVgscu0U5JCrAdGZZSZBP4dowRWwRDkeGseGOZWvs3OHNNbooR8cV2VUTkJ1aAnKMCDiWXikMWYIpBC4NCeepgWHQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:14:49.6338
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 143c9e64-4b16-4676-0c98-08df60ccd07c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B4.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6893
X-Authority-Analysis: v=2.4 cv=RZQFmFtv c=1 sm=1 tr=0 ts=6b2b82fe cx=c_pps
 a=B83JijZ7EzXLHUDiN273XA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=BFyjtG2bFOLFC-m30_gA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfXxe68Diiivmv+
 034rm8o5mqhsVLF4K0EBmfI0/BksW+3WBvZwM+T+aDF407wZeEpt+3XG1fFQCxSatzEzHhYcyV4
 cr+1hYCE0HBCQZsz+uZyuZNfNx1+Dw0=
X-Proofpoint-GUID: mqCKHySl14q1mQFdvTIl4Oj6g_VGtRDG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfX0nYnzwZDaqLA
 sIMvtuijVv7rTV8WQAsj/yqv06wQL5ILnWsFv1HpwfM0uRQNGBMvDs2IuVJxxAWBwbA6lt7iuzN
 YbZ3Al6bVslfDEotmL4cO/RhDLBeyPiqzR9zPc+tJNNgNYghi+ixNI83QX/Qthxynb0JcdPHJbC
 S5zS/SAKXOVt+B/NmgUS2dGWNbVREnzu78f087V6Ip2//2i7u8e7cOgvNL/ik/u83xjaGLTXIOy
 Dz42IMxmhV8S1PsO4goNer3uzMgM7wIhgu+fBhs8QKOU6yUsHJmIeFhtRodBalZyTEw0lIu8hdj
 A1WDZc0ODohTsDj7bnC/uEzovJaJNvPCC65oTJnG4lhFC+unACvFku3nQIUGzl2LZJpZeXIZkme
 V78HUGwsQp+9pOY/RsEsFI10MrjiVpxpgokkJt/M8vwn7N/HJrvRTEKDzfOQZ3OO0dwB9lQBT2W
 OWD9DhLDT/KKPYTtKXQ==
X-Proofpoint-ORIG-GUID: mqCKHySl14q1mQFdvTIl4Oj6g_VGtRDG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 phishscore=0 suspectscore=0 clxscore=1011 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230030

On 19/11/26 13:44, Wang Haoran wrote:
> cal_init_camerarx_regmap() builds the CAMERARX syscon with a plain
> regmap_init_mmio() in the legacy fallback path and nothing ever calls
> regmap_exit() on it, so any later probe failure leaks the regmap and its
> debugfs entry. The fallback is precisely the tolerant path used with older
> device trees, and defer retries or unbind/bind cycles stack one leak per
> attempt.
> 
> Use devm_regmap_init_mmio() so the regmap is released on probe failure and
> on removal.
> 
> Signed-off-by: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
> Fixes: 8148baabd1c4 ("media: platform: re-structure TI drivers")
> ---
> 
> diff --git a/drivers/media/platform/ti/cal/cal.c b/drivers/media/platform/ti/cal/cal.c
> index c3c1073739a5..460d3e5f14d1 100644
> --- a/drivers/media/platform/ti/cal/cal.c
> +++ b/drivers/media/platform/ti/cal/cal.c
> @@ -1123,7 +1123,7 @@ static int cal_init_camerarx_regmap(struct cal_dev *cal)
>  	config.val_bits = 32;
>  	config.max_register = resource_size(res) - 4;
>  
> -	syscon = regmap_init_mmio(NULL, base, &config);
> +	syscon = devm_regmap_init_mmio(cal->dev, base, &config);
>  	if (IS_ERR(syscon)) {
>  		pr_err("regmap init failed\n");
>  		return PTR_ERR(syscon);
> 
> ---
> 
> PoC reproduction (7.4.0-rc2, arm64 QEMU virt, unmodified kernel):
> 
> Device tree injection, spliced into the QEMU virt machine DT:
> 
>     fck96m: clock-96m { compatible = "fixed-clock"; #clock-cells = <0>;
>         clock-frequency = <96000000>; };
> 
>     reserved-memory { #address-cells = <2>; #size-cells = <2>; ranges;
>         cal-regs@7f300000 { no-map; reg = <0x0 0x7f300000 0x0 0x2000>; };
>         cal-camerrx@7f310000 { no-map; reg = <0x0 0x7f310000 0x0 0x1000>; }; };
> 
>     cal@7f300000 { compatible = "ti,dra72-cal";
>         reg = <0x0 0x7f300000 0x0 0x1000>, <0x0 0x7f310000 0x0 0x1000>;
>         reg-names = "cal_top", "camerrx_control";
>         interrupt-parent = <&gpio0>; interrupts = <6 2>;
>         clocks = <&fck96m>; clock-names = "fck"; };
> 
> No ti,camerrx-control phandle is present, so the legacy fallback runs and
> creates the camerrx regmap; the probe then fails later in camerrx creation.
> 
> Trigger:
> 
>     modprobe ti-cal
> 
> Result:
> 
>     cal 7f300000.cal: failed to get ti,camerrx-control: -ENOENT
>     cal 7f300000.cal: Unexpected CAL HW revision 0x00000000
>     cal 7f300000.cal: probe with driver cal failed with error -22
> 
> The dummy0 regmap entry remains in debugfs/regmap after the failed probe.
> 
> Note: the PoC was generated with AI assistance and the vulnerability was
> found by static analysis. The device tree is trusted input (a bad DT
> requires root or physical access), so this is not a security fix, but it
> prevents a potential resource leak or system failure on a failed probe or
> an old or malformed DT.
> 

Thanks for the patch. Although this is only reached with old device trees that
lack the ti,camerrx-control property, all upstream DTs use the syscon path, But
the fix seems correct to me.

However, the Fixes tag points to the commit that only moved the driver. I guess
the code was originally introduced by 65ee4280f19c. Could you please check?

With that corrected:
Reviewed-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>

Thanks and Regards,
Yemike Abhilash Chandra
