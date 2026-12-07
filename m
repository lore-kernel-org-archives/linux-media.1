Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648285;
	b=Q1euazcHwZsaSpdo0O7/iLe+bEV7OpZ9ZdinTBIr6iJ67DJHsn7rHUS/Sexnuf1c0b7p
	 hsXy6QeNKiJjHoT1EtlZpihp4SKdA6xmy+X3hmtgHj8eGIDY+x5wRWtwb972UnvMrJP8J
	 VrXqQWGqGJ56EqYuUElADKL6ShI7aQpmlHa5NgbZQVtndNZv9LhI8LZp2iXct624qwUEK
	 Q9Fkj0fjq5er3hQBidjMySmEmjsmm+GoFBTQvh0ePqTh8naO6rvx8HY4we//z/mfVoJaB
	 glSBPDVyYYTISw35T21nJ1JntpYlWLJkhWJKeL4ox5gdaRgqS18AL/GeKJgy66wsRkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648285;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hFT163CVViE5NP2K0FCtdo1Q8Abe6vxHT9wloF8f15Y=;
	b=rKoz04OL3j3XRSdg/jxlU3iAMjRo1FGqj68bSlqkfv/bN0DtbwkoQg24AX1Chnx8no3L
	 +jEFExlxM5FImYSjE0kyVnFEgqxTJ/LA4UtaCUr7MPZfiX8NggRZDnchuyj6ppj8UiBKd
	 V/XlWQkLkvz50R+nnLIvGd9JuYQLd6iWxDgLlG5ICu3JZMQKNKH3i2wEd+VwAmvCNyAYT
	 po5qsqHB+w2sT/Km//5wRzjfLiz0a65yjTgQ4LBaEIE7gIlK4//3JXgsCyANhz4IPAr0h
	 lFM6fkJgGr5NNzyf9uCrpsTgeUmq/v1bSvW8PoXvNfsKBS8Xojgfsg/i395BO2JdYyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=TkVFwWXQ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Bq5Hdy6t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E8A60A2608
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E8A60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=TkVFwWXQ;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Bq5Hdy6t
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7APb0x3053494;
	Mon, 7 Dec 2026 06:57:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=hFT163CVViE5NP2K0FCtdo1Q8Abe6vxHT9wloF8f1
	5Y=; b=TkVFwWXQ0XJcL3chsrJNSnk5QMIUB5KhU1LUcD45IV9bPwqEpN44fGJiZ
	enKV4sC+QAU0feSQiaBo8IZupVSDn+jYfsJfCrNJ/VXuc37HiZTPal8zYDZz4NTi
	Mqd+UnSW4Amc/65L57CvyrJnwbxVfXbwQHdd0nqQej0vNOG3iarh0qdGMCauSEZv
	Tr3GuI5JnfxzqSKt/YOhI74+/wKzXn0mnZmom31NE0p6q2l846qRe9NmLTp/q5kr
	2jN1S23acPt0Y0xwxAQgipZ1gIwwoTKvRMNv7aEB9AHUInAJW2iOvzIkW9ZEJTI3
	TzY6Ety2Qd3iIGd/85NtlL99QHlLw==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012063.outbound.protection.outlook.com [40.107.209.63])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jdnqxt5va-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:57:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TppjxImVpg0BuqMYS+VwIKjGRqV9jDvsw/iMtjt1Bj2Zk9q/55LpYEHw8fls+A+QHk85SVGtYzxSG3DRNFoG4/syF0uZhHZdNT22EgL3GtxMbtvlKkjbXmPjzRbiY8D8v3nlLbg3B+v7crz1Up688+DKdEcFDjibDh0Fwrut5nrZeBiwzn59n2f35QngAr5QO/t3CW2MCh5lgiL7tPPBUiTJLRGEuFhg1L4AQY0L/sXzsvFV7znX/vAY/cXtmZImodtP73X6zumqOOJYtCPfjYfwcZQGjLmxGBEneHSlGq2zgDCYHXR3ZRhDZY2ZZVdWRgLD5sWy1TDbNE/f7IDOwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hFT163CVViE5NP2K0FCtdo1Q8Abe6vxHT9wloF8f15Y=;
 b=kxtpOqhS0hp5UysKKC157hcdfttZauVbLLfUZb0zzfku8BpPmTd2QvVbrJmlQqDOuGH3VP6HPS+UyopN0ijksB+C8K2rDTjkBl1MmUFHoiEZCy8dkXyDr/cmVDi9o280SkXQD/qoNGHJrfZc1rhhMWcd/dp7bwY0Bf6KMMqGpuiGMYRznx7X14Ez/ZV0HjDuSG+ClL++xyKSEMhI9ALqoY78X3z2BAVLv+11LovDzZR7xj4vuStAYfzA9+LYqt6dvx0eKC33PyvGApEaVahTQdqgTfoEM2FYOJfr2U78s64RSbk2dAHxoBgB4Drc0O4rqIQKGSWtg79f/X4RnCm0+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hFT163CVViE5NP2K0FCtdo1Q8Abe6vxHT9wloF8f15Y=;
 b=Bq5Hdy6tXAI8SSFcy+AsUcFubHseT4WP9NthwBVQToId0C4SwyggiFJHnJVprHrw1xgcSiAoPF+it8iib2QWxaAYgG3PvY7jipMsDqkju0c2ucJNy43Qy4nzRXd93iPUMgTyt0DOjc/gkWSZGcgFW9gDzCoCGs4r0Bofkt26Yw0=
Received: from MW4P222CA0011.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::16)
 by DS4PPF717557185.namprd10.prod.outlook.com (2603:10b6:f:fc00::d29) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 12:57:43 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:303:114:cafe::10) by MW4P222CA0011.outlook.office365.com
 (2603:10b6:303:114::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 12:57:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 12:57:43 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 06:57:22 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 06:57:22 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 06:57:22 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B7CvHXJ2209861;
	Mon, 7 Dec 2026 06:57:18 -0600
Message-ID: <ba9211c3-3e7f-4d24-b058-fc7a856e65d0@ti.com>
Date: Mon, 7 Dec 2026 18:27:17 +0530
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
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <af06ce60-e260-424f-b1b3-ead92210d2a6@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|DS4PPF717557185:EE_
X-MS-Office365-Filtering-Correlation-Id: 4400532d-4a3e-4b71-f43d-08df5461aee3
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|7416014|82310400026|1800799024|36860700016|23010399003|5023799004|4143699003|6133799003|3023799007|10067099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261022113327099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261028144727099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 5IZrHpQYOgBl/iU3Msy6nd8ncz0eAHCBbtiKswagqScgd3YN5oEdda/zvl9+9uWuJOYsZ7XIcpINZ0lnprF0b3Ee+2miYLeKlIA3/4w3PMKY7SkbrUHhemPbRwjcI14UShFGz5DBHODyldvZhZnuu9sP9pkpzkhJsDjzS8+NQ00YPBtKfyDo+k3HjYUeTvOpe/WivuUZ2N1XMOJm5DTJVExon/cc2oH7d5IHjcCbDtaCoviVZeNKwdmeX6p5Ab5iRd1eFw3lXdrznuke02QDWjsRtrUcnkCl4Wnt4Rna/9ygHo8UsQJiMRotX/VHsHKNuhe691H3K5G7SSOctM5fsu1mxoFDKv43H2uZWcMX+3W2TLWKPmMQ+1m8gu3Z5xB0vSIiRhTyOh2eYxdvZSJFJJjs8Twvvppq+ws49yIseNCdr+1vLNBGUXhy5RwHKrhh6tqxYZrAfLuYNFOvl4XbEMaiFqMHREBQc5tcg9pYrGj9YQk4Mna3dE47O34QEWtol5sHI+D8BgIvDq/QImEuS6bMgRofyLaYtmovl8hdWsvcQiZniKnaI8/7ONjbTc7S83IB31RGy44dFLmAYkb3aRbZuMEXfP+9elDhPYceUmIdrQfGnhr/fCzY3ONtbN9QHUIsIfdBY7zXD6MHIyDBRiK5c9YWrVYCA+d9M2BptWPzwqG28b9GTa7SZgk0j9dBTGwVW0RH4dvG0MFswQbSaw==
X-Forefront-Antispam-Report:
 CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(1800799024)(36860700016)(23010399003)(5023799004)(4143699003)(6133799003)(3023799007)(10067099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 bTdYsU0AIvd+mF4+yKC1OA+ze59GSf2TtnfuUn8KKDQMvtOk8AgU1+73l6gPW+0s48zF38fhRSJH+IMwsmY699H3m1Vk1KXZnHcOLqCdP4vIYE8pWGdmT+RupQLAxMxSDzPBh2/TZ3BSAWruTD+h+mno11bp4zgAlcClZxxQToGtCZsYVhlFYBjqidNz3xHx0W2v4Dof0nJe08zjTxu4+jCapLqe+7EwbhPL24N3RHt8xRpeBqzBsp+bMDluig26AVxxRiiQfwYZURcdCuzgo6JPevfd+XTaizVuDbrzkktDF4l7YORWmOLe3gEL89AviRARwstODMEpRGK2vougDBuHxXSMU2f9bCiXOr5MzO+9cmgnDr9vFpuG8YLwT6y7P6XeG0nnv+vY0TitMvvXZmis/Sd005NuCwbNQiiXQ3Itb3bYFe59afu7cTUEDrDS
X-Exchange-RoutingPolicyChecked:
	l1WC0jjbBmkIZlgKcBNTAUjIUL54npwoUxrIQLO7zjrR0Co043f0IJjwj5qvzqYNZhYnSrbk1uMv7BZ64CDUpXTSIkIoBFXA/qvwrvKbkYCFhMH7OZ90E1hZ5U6AUqkQdQ43G5MyUGx8TxVDqCifekjoaDXzVqjiOG8h09RmI1fu7s9cPNWBxEgw/RUMnnXAeyF+TKNRbc8loeMTRUJBj56PYlt+/Lao2IIOLvYn9YWi14u9NQcxO1/gUfzT9p0rHP+DqYuNyqu4kG7wt1dB5tsgwSl7K6SN2oUzxS4MbL1nAVj8+pmkKusBTGlGTouvcADF4XIHFdONfxKTpyHyKg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:57:43.1393
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4400532d-4a3e-4b71-f43d-08df5461aee3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF717557185
X-Authority-Analysis: v=2.4 cv=a7GlZkSF c=1 sm=1 tr=0 ts=6b16ad4d cx=c_pps
 a=LuZzWHkt6owZtXSR6Lkpbg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=phjNmS-n94OEsFKQmIsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX7teFSZ3IEwV0
 QfcvFi/2cOHkCbaXEtMdl+ISwJYS28GoR4qaCmuwsSVKzxORouT4IhaX7Ie6qQf0tJE4s9nnSET
 CZhtc578d1Baz4GY4RUgyr2cb8zlUpM=
X-Proofpoint-ORIG-GUID: XnLAZCU-vWxE9sX643kIuananYHi64UO
X-Proofpoint-GUID: XnLAZCU-vWxE9sX643kIuananYHi64UO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX6YvCqZV+Beol
 SWx1OlX0y2sqj5unxYyLApAViu+tNbz5Jx6phjnoEPI3MwalnA7Mt0LwQQUdfLH0YviEvhyYgyE
 LcGW/pqhxLYasUX31Q7Aml3+jlMyg/MH4hF3lEo9b/PkP523Xy1mExjdf4J2Y5UH/s+36P2YskZ
 8pI3OT5syWmzQfBYiSID9FLJlqyDmZEjCIyd6BJ1vKobJuQROau7KXMEZOaGyfaSL9+vRNg5NfQ
 XW7fi5vssAOQM8MuyQlu2XepfiK+FpdVg8yuBdHk4l3xwjDtHZ63GS3eZVqAp0czQ6mtAVJYtR+
 0m5UgWnmRTAI0KIONCXam/AT8RTe6VFS7d+5uILdrWqgVhFGlfWAzZ/7FY8FHlJ/iOmmnZoSDj+
 2CNrXSelEXekl6DMOVzLJmAOUnYkRq5ZRobJSF2Kn2FQaAEc4XjkJyVoBIJ+MoRyCwzu2Y3PPUM
 P+GYTh9DBBLCIc3EFIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 suspectscore=0 adultscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

Hello Nicolas,

On 12/3/26 10:34 AM, Siddharth Vadapalli wrote:
> On 12/2/26 7:39 PM, Nicolas Dufresne wrote:
>> Hi,
>>
>> Le mercredi 02 décembre 2026 à 11:26 +0530, Siddharth Vadapalli a écrit :
>>> Hello Nicolas,
>>>
>>> On 12/2/26 12:59 AM, Nicolas Dufresne wrote:
>>>> Hi Siddharth,
>>>>
>>>> Le mardi 01 décembre 2026 à 10:56 +0530, Siddharth Vadapalli a écrit :
>>>>>> device caches can spawn a worker that will signal the fence when the 
>>>>>> memory is
>>>>>> actually ready. On top of which, you can deliver the fence once the 
>>>>>> transfer is
>>>>>> proven to have started, rather then when its complet. Sub-frame, 
>>>>>> unless you only
>>>>>> care about really slow devices, introduce very tight timing which 
>>>>>> only dma
>>>>>> fences will really cover.
>>>>> On platforms where sub-frames work without DMA Fences (Hardware-Managed
>>>>> Coherence or ARM64 pgprot_dmacoherent mapping), I assume that the latency
>>>>> advantage is noticeable (as documented in the cover-letter). The usage of
>>>>> DMA Fences will cover other platforms as well, but that would defeat the
>>>>> purpose of sub-frames due to higher latency. Hence, a limited support for
>>>>> sub-frames looks better despite not being supported on all platforms.
>>>>>
>>>>> Kindly let me know what you think regarding this and please correct me in
>>>>> case I have misunderstood your proposition for the usage of DMA Fences. I
>>>>> look forward to your feedback.
>>>>
>>>> I really don't see your logic how DMA fence has **much higher latency**
>>>> then polling for a V4L2 event. But let's me describe from a video receiver
>>>> point of view what I had in mind:
>>>>
>>>> - HW signals the start frame
>>>> - As needed, update the sub-frame signalling (e.g. if it changed)
>>>> - Emit one V4L2 event with an array of fences for each sync point
>>>>
>>>> At this point, the buffer is empty, but userspace software can already
>>>> start programming the lower half of the ultra-low latency pipeline.
>>>>
>>>> Software component would simply poll on the fence, like they would do for
>>>> the V4L2 event. With the benefit that each thread can have its own 
>>>> poll, so
>>>> you can wake directly in the thread doing the processing.
>>>>
>>>> For hardware component, ideally they handle fences in the kernel. This is
>>>> true for all the GPU and NPU driver today, V4L2 is lagging behind. This
>>>> way, driver can go as far as using dma_fence_add_callback(), and trigger
>>>> the next block with the smallest possible latency really.
>>>>
>>>> To continue the video reveiver:
>>>>
>>>> - HW signal sync point 0 (irq), fence 0 is signalled
>>>> - ...
>>>> - HW signal sync point N, fence N is signalled
>>>>
>>>> You cannot really achieve all this with just the V4L2 event alone. 
>>>> Remember
>>>> that this is how video games maximize their use of GPU hardware, its 
>>>> really
>>>> mean to achieve the best. Another aspect is that fences can be safely
>>>> shared accross process, where if you share you v4l2 device, you also give
>>>> control over it, its unsafe.
>>> Thank you for explaining your proposition in detail. I agree that my
>>> earlier point about the DMA fence signaling latency was incorrect because
>>> the driver on the SoC (j721e-csi2rx.c) polls for DMA progress using
>>> HRTIMERs as a trigger to measure progress and it does _not_ get interrupts
>>> for sub-frame completion.
>>>
>>> Just to be sure that I have understood it correctly, I am attempting to
>>> describe it below:
>>>
>>> 1. Instead of a V4L2 event every sub-frame, there should be just one event
>>> at the start of a new frame.
>>> 2. The event at the start of a new frame should contain an array of DMA
>>> Fences passed via a sync_file file-descriptor containing Fence0, Fence1,
>>> ....until the last sub-frame is covered
>>> 3. Userspace applications can submit the DMA Fence file-descriptors to a
>>> Video-Processing Pipeline
>>> 4. When sub-frame X completes, the Capture Driver (CSI2RX in the case of
>>> this patch series) in its IRQ handler will invoke dma_fence_signal(fence_X)
>>> to notify completion of sub-frame X and the Video-Processing Pipeline that
>>> was polling on the DMA Fence for sub-frame X can start processing that
>>> sub-frame
>>
>> That is correct, though you can signal fences from other context too, IRQ
>> was an example. I had in mind as reference some display controller, that
>> had N configurable line IRQ. Typically, polling + sub-frame make sense for
>> slicing such as slice encoding, where you will have at most 16 slices per
>> frame, with frames being 4K or more worth of raw data.
>>
>>>
>>> If my description above is accurate, then, I would like to list a few
>>> reasons why the above will not work for the SoC/Hardware that I am using:
>>> 1. The Hardware doesn't support interrupts for Start-of-Frame and I have to
>>> rely on a HRTIMER-based approach where DMA-progress is tracked via the DMA
>>> Engine API (get residue from DMA State using dmaengine_tx_status() API).
>>> 2. With the number of lines in a sub-frame being small (10 lines for
>>> example), the number of sync-points and therefore their corresponding
>>> File-Descriptors for a given Frame will be large. For 1280x720 resolution
>>> at 30 FPS and the sub-frame size being 10 lines, it will mean 72
>>> sync-points per frame (i.e. sub-frames) at 30 FPS which is about 2,160
>>> File-Descriptors being created and destroyed every second. At 60 FPS, it
>>> will be even higher with a value of 4,320. Overhead here is that of
>>> sync_file allocation and installation involving locking. Additionally, if a
>>> userspace application that consumes the sync_file slows down momentarily or
>>> isn't scheduled for a short period, the number of FDs that are open will
>>> increase and lead to a ulimit exhaustion for that application/process.
>>> Moreover, each FD has an associated 'open' and 'close' syscall overhead as
>>> well so it translates to about 4,320 x 2 syscalls per second.
>>> 3. Currently, "struct v4l2_event" has a payload limit of 64 Bytes (__u8
>>> data[64]) which can only accommodate up to 14 Fence FDs (4 Bytes for
>>> Sequence + 4 Bytes for Index + 14 FDs each being 4 Bytes in size)
>>
>> Can you explain the real use case where the CPU will actually keep up with
>> polling and waking up every 10 lines? This is ~0.5ms, or over 2000 wake per
>> second. The CPU scheduling latency will reach the roof. I don't think
>> either your design or fences is applicable here.
> 
> The use-case is that of streaming video frames over Ethernet by packetizing 
> them (encapsulating them in Ethernet Headers with RTP as a protocol for 
> example). Without sub-frame support, there is always one-frame delay plus 
> an additional Ethernet-Side transport delay. On 1 Gbps Ethernet links, the 
> Ethernet-Side transport delay is minimal compared to the 'one-frame' delay. 
> Therefore, the objective is to consume sub-frames in Software and begin 
> packetizing them and sending them over Ethernet as and when they are ready. 
> The lesser the number of lines in a sub-frame, the lower is the latency 
> (since it is only the last sub-frame's packetization that adds to the 
> latency alongside the Ethernet-Side transport delay).
> 
> I do agree that 10 lines per sub-frame may be an aggressive value, although 
> I have indeed used this exact configuration when testing this series and 
> measuring the packetized sub-frames on the Ethernet Wire. I am quoting 
> myself from the cover-letter below:
> 
> "Enabling sub-frames with each sub-frame being 10 lines and the polling 
> interval for HRTIMERS being 100 microseconds using the following commands:
> v4l2-ctl -d /dev/video3 --set-ctrl=buffer_progress_size=10
> v4l2-ctl -d /dev/video3 --set-ctrl=buffer_progress_interval=100
> shows each sub-frame being queued to the v4l2 event queue every
> 258 microseconds on average (with a total of 72 such sub-frames
> i.e. 720 / 10) resulting in the entire frame now being queued by
> 18.5 milliseconds and a blanking period of 14.8 milliseconds.
> This not only proves sub-frame queueing to v4l2 event queue but also
> shows that the OV5640 sensor which also supports 60 FPS seems to have
> the frame ready by about 18.5 milliseconds even when operating at 30 FPS."
> 
> This was validated on a Texas Instruments AM62A SoC with Linux running on 
> ARM Cortex A53 CPUs clocked at 1.4 GHz.
> 
>>
>>>
>>> It appears to me that the current patch series and your proposition are
>>> addressing different problems:
>>> For Coherent platforms, the current patch series is a lightweight and
>>> simple approach to enable sub-frames at a fine granularity to lower the
>>> processing latency as much as possible.
>>
>> Its only a tiny lighter then fences, with the difference that with the V4L2
>> events nothing happens ahead of the critical point. The overhead is inside
>> your realtime slices. I think you want a different mechanism then V4L2
>> event here. One where you don't hammer the kernel CPU scheduler so much.
> 
> Thinking about it again, I agree with you that the current approach may not 
> be the best due to frequent HRTIMER based CPU interruption and rescheduling.
> 
>>
>>> For non-Coherent platforms (not in the scope of the current patch series),
>>> your proposition of a DMA Fence based approach with the aforementioned
>>> overhead and a limited sub-frame granularity at the cost of a relatively
>>> higher latency is suited.
>>>
>>> Therefore, I would like to know if the current series is acceptable with
>>> the predefined scope of Coherent platforms with the aim of being a
>>> lightweight implementation that provides high sub-frame granularity and low
>>> latency. Kindly let me know if you have any suggestion regarding other ways
>>> of implementing this while still taking advantage of Coherence and keeping
>>> the overhead to a minimum on such platforms.
>>
>> Unfortunately, with the information you provided, I'm not entirely
>> convinced its a proper API for the task. Of course, I'm just one co-
>> maintainer, and not entirely focus on acquisition, so Sakari, Laurent, feel
>> free to overrule me here. I'm obviously playing the devil advocate, with
>> the concern that if we commit to yet another API in V4L2, we should make
>> sure we don't do trade-of where a better solution may exist.
> 
> I appreciate that you are reviewing it with the intent of finding the best 
> approach to address the problem and am thankful for that. Feedback from 
> others based on their experience and a fresh perspective will certainly help.
> 
>>
>> So base this additional data, I think we should seek inspiration in the
>> real-time audio pipelines, but with frame signalling in mind. Your use case
>> is based on predictable timing, which is how your kernel work. That your HW
>> does not do SOF directly is unfortunate, but you already said you can
>> figure it out with hrtimer. It basically mean you can already generate an
> 
> While the DMA will mostly operate in a predictable manner (and write the 
> video frame to the buffer at a constant rate), a DMA residue check is still 
> required to catch those scenarios where DMA may be temporarily delayed. The 
> HRTIMER frequency can be programmed such that we are interrupted at an 
> interval where the expected number of lines for the sub-frame _should_ 
> theoretically be written to the buffer by DMA. We verify this using the DMA 
> Status and once it is confirmed we queue the event. At least this is the 
> current implementation and may not be the optimal approach.
> 
>> accurate timesamp of this and you know the acquisition rate (just like
>> audio). The SOF is earlier then when you can start processing, so it would
>> be the perfect time to calculate the deadlines for your frame. These
>> deadlines can be passed to an RT thread (or non-RT if you don't have a use
>> case for not being late or very fixed latency), and your process will
>> simply use the deadlines to decide when to batch the work while maintaining
>> desired latency. You endup removing VIDIOC calls from your processing loop,
>> which removes context switches.
> 
> I will spend time thinking about this approach and its suitability to the 
> use-case being targeted. I shall get back once I have an implementation in 
> mind. Thank you once again for your feedback.

Is it acceptable to have a new IOCTL that allows userspace applications to 
query the 'progress' of a capture? The driver shall still continue 
servicing DMA interrupts for full-frame completions as it already does, but 
it shall additionally allow userspace applications to check 'how much' of 
the current buffer has been filled. With this, we no longer have a hrtimer 
overhead and leave it to the applications as to how frequently they wish to 
query and process the completed sub-frames. Please let me know your 
thoughts on this approach.

Regards,
Siddharth.
