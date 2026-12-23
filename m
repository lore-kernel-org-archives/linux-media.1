Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012075;
	b=015pnIvW0Mj25L3k0eQT+N6UtRLZ11iJxm4FpyGEw+8Ik2tl4PM6H8jw0Q6LMnrF4HBf
	 N3/IYRb/OWy0pOFeXM/of67CEEmuRDRdgGVySJAsTFkBU4cWdKTQAEqiAZG1qk3gdWX8m
	 WKVh4+tSmsi0eWBHMLCXiodSc9yI3aMeMw9/QICA6zZZHq2whr1XA1ju6EdJfpCD4MtCw
	 7GJqBmCJ4iu2hxzlaQWv4NHlCxS9bEFmTkbL3zWaHmywed7lnb/hr3K8XgIzumhe/xXNx
	 /RFqlPoffkuHwuCo9xwly9mHSyH7akJLqWo/1c0uwL8eF3flVmoeiytZ3Va1icViYdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012075;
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
	bh=BM/V4xnGwYpN2/rpUhIwRVp8e7ezobb++pLjJSUvRLg=;
	b=SZOG2mt7bA6KoIjQx8edJ5LAnVB71geCKy4gqDBNuMufXV8Y+1xrNKYzJfljHHPqqFyj
	 AYjcfBt26sb6/L3Eluf5KOzYgJQcgFbpFUwqLiE9bwCvavd6eA7ulm2/R5B1sELoZDfUb
	 Ok5s8nwLFbvEPIA8lLkkTtEChg1yVIYGn0cdMmHEwjoP5pMewSnQ8hyfEolgR6dIJlUAc
	 rvY9kERZTyAVbyABZeuPKvigLEH+5ntFEPsU8EIvfh5qg7y/2RtH2ylc0vDzZTp+wUZbk
	 mO8hgCSAR8OYoAsCsufxxGPWTgLXoH+bZmWbY5CT44xi8wx6jvWt8paAvvpgohbGfLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=q240jL9q;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hfKxKece;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6468C606A33B;
	Wed, 23 Dec 2026 07:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6468C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=q240jL9q;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hfKxKece
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BN41gIJ3273740;
	Wed, 23 Dec 2026 01:47:47 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=BM/V4xnGwYpN2/rpUhIwRVp8e7ezobb++pLjJSUvR
	Lg=; b=q240jL9qlAQMkZjijE6uj5CM62MTrr5ls/1EOx2cWiY+h/yfprBpg23vI
	6tGNGhZ3mcLyt2xKEJC1pmepTI/vyOcULseDmIJD/viskc1Y2ZV+NlL0Yw0JTw84
	BYdl+OCYH36ehd81RS5MiQN14/obyiRScNr5s8dyY4hYpSQXyeNpWZ4lPL3Fq/aM
	54tlyAnwWVlOVV0xrdAvWcbgArjMR0zA/uYzx22Ij381lG8XodDuEX1eYgfGhuEo
	aOMoSywVTc1xED3DeVsDEfJZgc3ofBFAx9q4wODAnSUQmo5GDnVmCb50eoTs77TJ
	L8hKcrxOQ/CQ7fi1agD4AahZig5EQ==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013054.outbound.protection.outlook.com [40.93.201.54])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jr1yu2b9p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 01:47:47 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eQRRYTJicl2p6opZ9Twve+vwc/WTdTnF6/cqAX+WNSxF/JHZ/GiIKeu1G4LlIBTl9RZZSJa3GFrzA/H0XkWAVXBTHcmBIZBCEXzbMuulazdn7Rfwe/lUZ0wIvT0Fd5g/aYk+7M3PSSijmasdRTgq1y2bw5eFFldkafCIGc76UyiD5irW243UGdRvznTJd7a140RT1MYzl32+aYgfsWHkbij/2425Am7xCM9xo6YabgkMEbfeVv/qCwROdP8uHheNW9Adj7fBG9JGTrrVH0zShDgb+qjQZPjb4DDl6w6CXktox0Sjqi+vN5jFaW43Fy0/cVSdj37BqDV7HFDBfs3YaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BM/V4xnGwYpN2/rpUhIwRVp8e7ezobb++pLjJSUvRLg=;
 b=Q1KYr9OAJMWwRFR4J8AG7NqlW7B88aYxkRRgXhhOsOm5kju/FOb/FSl8ucyXN26hsOGy7L00Ew5FzBgHxXvIamAh0xgDArzO7CB+rFSV78QTxbB0RwdpoT5/GfKEtJ5LALokyotUM/9poCokILIc9JoHgIMcvE4YQ2Y6IUEnJXuFBbRKpb4xVlYjoXmPiDXLt+B8Q2DW7xHi3k5EIfGCQmKmByTWmHCiM7jV9IggE++LiuHbUzcGoCI1BsERralf8+w5IahBpMcXIjq3W0aCl2+KqjN6+SJy/uDreJx1IdzeI7UK/5esRZAumqP5cnCWHHb2/Rk/RUQZGLfpU8NxpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BM/V4xnGwYpN2/rpUhIwRVp8e7ezobb++pLjJSUvRLg=;
 b=hfKxKeceCAQEBG99RfNktqQT9iP0hehd+HzOgUetA3dMGF7w+5itatj69cHB3ni8yq9IbsAP2s8alMw6Lq2AgUWz3zdmh8ffCCyRp8QIbpPyHXm/mYGm8hDB5yFs7bIg1a1xL4C51Z+CCtoR2ViLvG9ItJhEtfROsOErO3YvhUU=
Received: from BLAP220CA0024.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::29)
 by CY5PR10MB5939.namprd10.prod.outlook.com (2603:10b6:930:e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 07:47:44 +0000
Received: from BN7PEPF0000009C.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::36) by BLAP220CA0024.outlook.office365.com
 (2603:10b6:208:32c::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 23 Dec 2026 07:47:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN7PEPF0000009C.mail.protection.outlook.com (10.167.248.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 07:47:44 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 01:47:31 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 01:47:31 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 23 Dec 2026 01:47:31 -0600
Received: from [10.24.51.219] (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BN7lTwp1507026;
	Wed, 23 Dec 2026 01:47:29 -0600
Message-ID: <c98927c0-4381-4577-8c6c-3719ca5c700b@ti.com>
Date: Wed, 23 Dec 2026 13:17:28 +0530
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
Subject: Re: [PATCH v2] media: ti: cal: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, <mchehab@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261203033537.58786-1-hppiscas@163.com>
Content-Language: en-US
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
In-Reply-To: <20261203033537.58786-1-hppiscas@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009C:EE_|CY5PR10MB5939:EE_
X-MS-Office365-Filtering-Correlation-Id: efe0c360-b7e7-4c8e-e4e0-08df60c907a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|56012099006|13003099007|18002099003|22082099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XQkeeBFsQdYVYnYWWxnVioaFYAEolUZG6t8AVowifkLvQ9eZsWhWS8x2W3fpCqjJA5+xYAimJJmdqBsUZHqgzbvDmZbZYVRyVoQ0atzZIPNYvazqUEcCX7uA+leO3v1A5CaptFHZ3o1wwWKjIGARSLZpEwRvS8M1yCpMROVEm+rGRITEuQCu0g+MD+xlpmhsnoEm9LgkK/OIT+xtc9OhRqaIdmsnJR6DDe8KwEBPTS71gMikLfuz8XWVwZfvbIvDlXlTcv9U63Tj+WSgTRbUwBxBFPwtdpX35L7J9Y6gNeY08sPvyi0x1GsBz8RZnZ0ZbRl8E9a2xxVZYtKv7SwI8MYksXC//7Cvy+6ZqnKP4oreJB27JDv+ezYoreqQBUNiJMhEpr2qnog8WxoF9vRt5aHYjktShPf0lkjl3QNQpti5Tc5Zj3W81p8YRv1QX3Af7CI29On9W1wb4leUE+xQUP0Gos7z8g5vXtUNNgd1x9T2v9efqC3FhKEfua5CR9BGASxLWZNS1mI9GHxhnO2zSYehkPEDJ1uyZIzknGos+pdHfXqReYFaeJIV4hG/hpsUF80dMyx7NQ8Q8sjOW2pistjjO3ekwthI3XukwQYyeOD20X73+ZdILjMOSkzxHwxpRILo0BjLibd5rnGLInoWfQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(56012099006)(13003099007)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	do3k/Mz2I8v+lTNGaHT6zbtcYYJYDaJoZK2hAvQ31MruhuHHtVCn7bBNG22B4V7re9P4Fxv3aAXSRAqrEQtjI3jjoNO+41ix9tbufQ+DYSQcpG9zQ71hOhZ4Kp962mjRkMJuj4H3CZ5TVEfhW98+fLV4sC2PEK/kRzPnm22l0sBlcSL5LttvFx7PU7eA8xJCav6FDRYMqzyn4NRzsYxH0HwqLB/rm7Wne7G17+bqM/Xl1z8XfCM85m8LlpYD9eG+DniyOUhE9fyDQjbBWV+58pa6ZjXbabcIU0x+vD1du/o7O1bZ4840GHjP6Bfp6DyAUsfymT9tnel0yVlBroW5OrY9nMZGO6n70DGr44+wlNVp94BirhigdiJv83cZsnjg/y+owIpFgekRkvFK4RD4OJzVBBq2xeCqMxzsoyAsJC/djzgw4LW2rvQ398l74f7x
X-Exchange-RoutingPolicyChecked:
	PJNv7/ZXRFyeoTmLKZakOmU8SEuFZqVrPLo5ZgFl4UMaq9xEUeNV4rmsow4dBddT/678ULLsgf63yGshJ1sXD7/FByO/A6Pm8aOJ9MklYXq+FpWgD74LNaY49oshAMZoITrj+uj0+WM3idR8eNXxpF74GJEIWMpNXMI6+wb0ZD/1U0jTbTDNt4VejeO0gk9U4igs6XNWuUZjCJ9TuAzjLohHV7OrSZzrkefctbhv/hcexc9ApBuPfbaQwFYmRMPkjVSvZdoFdykJNpdUNrxMLyLyoryPE9MMqCkRftXwcWKsByxcqywg2KAbeqh5cuXQz9S7nouj+PYvUV34czJZ+g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:47:44.1587
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: efe0c360-b7e7-4c8e-e4e0-08df60c907a4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB5939
X-Authority-Analysis: v=2.4 cv=RZQFmFtv c=1 sm=1 tr=0 ts=6b2b7ca3 cx=c_pps
 a=KqPiDrE7WZWwkLuZ9HJZeQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=Byx-y9mGAAAA:8 a=LGTC_chkUzvudbXP2VcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX5XiOjyZBExen
 vQMrJxqseLg4l7ZmIjrWBWoBh4yk7FQk0YmKmPmA6Uv0Z3eWRltckxZlSkRt8p3VE60hJULx0NA
 BDZ0z77cDQX6yXblv1gUDrcy7rh/8dU=
X-Proofpoint-GUID: 9sO2f3XJUB1Z8ZiH33SNx2u7l7XwCDk7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfXzsiDHJltOdum
 a06Sn4BaScGfKC6eE2a2rJMhqbVGnHGs7QtM8um0kIQ4H+vWj5ys4l5r8AUeSHXFWZnXQ2Hau/Q
 HvuElp1I1IMs6mJY5dpU7IpOqTDq5aPHHn82YMnMZOZAtqTo7Dmz6X6xlJu5dlZTO0UnKpUy0KC
 KWLh88siApQlETdsk+cxHYxbEFQ1x2EOLHzOIlNKckz0ycCOYa/30pbquFW19SAP5kIRpMY+XN0
 aMqdl5xj9n7900IQn2qVfCCRqjjdbh5b0I0xVBX0z4Dt8XCe70UO1Skid74WAeA0TRx6hLnbDZt
 dlVMg3+0kBYDAEiJEMruBHJ2cwkUaJT2VpmknRfzUon4Tbg41CYZ4cODgh6O6oh9aSJFcpCpRFN
 xJSMCA+Bt5gQk1Ih8sSpzLr5CNoY0Q6TXOUWkzWz1Nzu75rixXewRcBjG2GtqchboB1VQQGahaH
 dnGHlwOxk8aL6Znv7jw==
X-Proofpoint-ORIG-GUID: 9sO2f3XJUB1Z8ZiH33SNx2u7l7XwCDk7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 phishscore=0 suspectscore=0 clxscore=1011 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230028

On 03/12/26 09:05, Pengpeng Hou wrote:
> CAL first looks up the PHY control regmap through syscon. If that
> lookup fails, the legacy resource path calls regmap_init_mmio(). That
> call needs the MMIO backend at link time even on systems using syscon.
> Select REGMAP_MMIO from VIDEO_TI_CAL.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 

This should go below the tearline and not in to the commit message. I also
see many individual patches being posted by you to different drivers with
the same fix [1], this makes it hard to review and track for the maintainers.

Could you group these in to a patch-set with cover a letter? Also read[2]

[1]: https://lore.kernel.org/linux-media/?q=select+REGMAP_MMIO
[2]: https://lore.kernel.org/linux-media/20261214-brawny-precise-locust-0beef7@quoll/

Thanks and Regards,
Yemike Abhilash Chandra

> Fixes: 65ee4280f19c ("media: ti-vpe: cal: Add per platform data support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> Changes since v1:
> Rebase on the media fixes branch.
> Previous version: https://lore.kernel.org/r/20261130133120.85015-1-hppiscas@163.com
> 
> Codex assisted with patch preparation and the changelog.
> Current review: Codex (Assisted-by: gpt 5).
> Static review only; this revision was not built.
> 
>  drivers/media/platform/ti/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/ti/Kconfig b/drivers/media/platform/ti/Kconfig
> index 03df5617e99df94dabaa0de49f1becff314a613b..e0fed6744334e8f59d73318902eb089305cbc7b6 100644
> --- a/drivers/media/platform/ti/Kconfig
> +++ b/drivers/media/platform/ti/Kconfig
> @@ -24,6 +24,7 @@ config VIDEO_TI_CAL
>  	depends on SOC_DRA7XX || ARCH_K3 || COMPILE_TEST
>  	select VIDEOBUF2_DMA_CONTIG
>  	select V4L2_FWNODE
> +	select REGMAP_MMIO
>  	help
>  	  Support for the TI CAL (Camera Adaptation Layer) block
>  	  found on DRA72X SoC.
> 
> base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
> 

