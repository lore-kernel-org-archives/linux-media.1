Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795958965;
	b=F51ZrR7VgOsvsBXGd+Y/l8ifSXwMkLsPb5f76Inb/xle4TLFHFW9j79xCzRwWozR0gOs
	 3Pm3rqPA5Kx5+g2sKO1Lx5Ew+QiNUc76vZdi/lahupHdoPshG60/xl03DVhtgajGhPdQo
	 rrW1/woaXoWR90DUZwfR8kunEX1lqa6kBwuOxBow0+a0k/kdFhw4s+ofNUGKbxITJJJ/A
	 NaYlUIgcqUVSYCAp8HJIdekC6g3ML/gTB4OgZGcKy4Z6gQc5QpKJiXo3gx9GF5sW7Rkwp
	 lv1wMP4tK8kgSSryirUo6ZoT43ZjjD/8HQFxoR/ooXAfPUAmS2tF6ufNOEn/xINR/sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958965;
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
	bh=WvMkVlgnufE81blLh8PusbqVQ3wf2MLyyR8MlKaqZto=;
	b=FEz6KqhcmH4Q71mWh6WBIpdSl5LM97rO10eDyjB3iJATktG9NDK3KpZZ5TO3j32dQyhN
	 n6L5O4NjrSsS+RbZET3Bq3EKEowh4Sd0vvkENjsQiIja7VcCzDGcVf5JRU49qCBuGWnS7
	 ytdqcR1GVF1pteiMNhK6HkDb4nZ+GdYnD1pCNaOt+CZvHjUc1fixhZ+DGi/OL3EvIh4ki
	 9B95wYp5yW1NR+Kyr6yj1NYNO9QM+5OMamDCqAPs//4D5iXKH8VwGUPAegtIQCu28nN96
	 +7hnfeHRwsMsrmpT8oA4qW9LxTfVyPKXgiJCQMM0XrpPphmU8+9a7xnAYu1AfLvI09w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XHulK2eo;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=heJ6sc5W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2FC606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XHulK2eo;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=heJ6sc5W
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6ATAL4i92889237;
	Sun, 29 Nov 2026 07:29:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=WvMkVlgnufE81blLh8PusbqVQ3wf2MLyyR8MlKaqZ
	to=; b=XHulK2eoD2QAX1kMb0igHnhQ1SkYS7D0z7uLfswI23OT0FjAkzlRmCGfV
	FWB6eX5PI48yCO9+zWs67srNdMGb/V7bnxDlTemPexJTAop6iAJ046yowAloJCya
	7YE3v244h7gJjIyjpkmWqC0jllw8fbR98UfonGJD8lGYm6X7RQTrDlu94PRMjp6U
	jt8QXWZXBGRQ6psypao9BKOcCT/umA1bgiolTAWdhzi/CFRV/j7feOxX4xBYdA6s
	9ey5PQ3S9eQ/9vVVvpg5T4u3ImvO5F9AEvVgEq0y+a8k7qDP+OWMSTYjRvCjzEjj
	rsXd5Iw68Anq7JkQTuSMsfaKukSEA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011025.outbound.protection.outlook.com [40.93.194.25])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j8gus8j35-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 07:29:13 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vUr3S2aSz6tgkw0Fmb+E+frAgXOXazRNk2oGl5GA8Dd2nRMxEssFnQPrNzSu/o9LnWdnvccCw7D55H4404OKeQLfMkREnN89j+1qRi9wZ3movCg25gWl0VUhd2bUs0hY6DOVGNXWo91qc7jmejiwHZpwUIo9P8/GC7XMO9SAl4/ZncgFOkYZWKVeQIPgWdtv7/VStG6zjdYarMgVSupfA9MtulPpLnveUnUfX62Tfjgs0USS8MjPEXMAJqAzOTtW5v9qJ2tHsNyD4EGxqPdxnhKjliJtVllfsZzkAr3B+s7H3eTZ1/ON4OMu9+foNTVAon0noeDDQ4Lkf4PRRKr9qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WvMkVlgnufE81blLh8PusbqVQ3wf2MLyyR8MlKaqZto=;
 b=J3j7wPLvSDjQIDWH3cGAisL4HHgfJtqy7Won8sNEM/SKp7v5xSs6daUkvy2BvlhrMkTQyWiIYB70Odud3dHnmWHAsV8/52T31sQAqMjhnBu0YbzDiLMj/9WMdtlcEKB6yrsG8uORNmBhnYtxZRTJ54JYefVwlvL7GeS6xQq9y/uo0iCH7ngNGA5tYTYPZALPCvJK0wZuHphvj81JOaabc/O9nrj+TfX6lrUUVYbMKUlJGA2Q7Kqgr1b5yrzN2aY/dMm5rMVOeYJGp9ZuF9MNLIRD8TnNTVPOp/Cj7B2+mptZIZvWpLlXNLQYVOMhqsGH9YUz07QSxCm22flUzkzVrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WvMkVlgnufE81blLh8PusbqVQ3wf2MLyyR8MlKaqZto=;
 b=heJ6sc5WRRJGHX4GcnJnqkZHDyGLkfLX3bVuYGcP021wHQ8PKilHYHRwvxO54r1HAkkIWNjd9esRescoUJ39sIu1nHI8Po/edm7KpFJ0yGVYO7fic4Owq5+02xOr58mmhCavNBlWpp2IgWYUbQ4etHDWZS3u+QF3Dw9+oeeODGU=
Received: from SJ0PR03CA0202.namprd03.prod.outlook.com (2603:10b6:a03:2ef::27)
 by SJ0PR10MB5786.namprd10.prod.outlook.com (2603:10b6:a03:3d7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:29:09 +0000
Received: from SJ1PEPF000026C5.namprd04.prod.outlook.com
 (2603:10b6:a03:2ef:cafe::3c) by SJ0PR03CA0202.outlook.office365.com
 (2603:10b6:a03:2ef::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.522.19 via Frontend Transport; Sun,
 29 Nov 2026 13:29:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ1PEPF000026C5.mail.protection.outlook.com (10.167.244.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 13:29:08 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:39 -0600
Received: from DFLE205.ent.ti.com (10.64.6.63) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:39 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 29 Nov 2026 07:28:39 -0600
Received: from toolbx.dhcp.ti.com (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6ATDSQVq2337407;
	Sun, 29 Nov 2026 07:28:35 -0600
From: Siddharth Vadapalli <s-vadapalli@ti.com>
To: <mchehab@kernel.org>, <jai.luthra@linux.dev>,
        <nicolas.dufresne@collabora.com>, <detlev.casanova@collabora.com>,
        <hverkuil+cisco@kernel.org>, <sakari.ailus@linux.intel.com>,
        <richard.leitner@linux.dev>, <jackson.lee@chipsnmedia.com>
CC: <linux-media@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        <devarsht@ti.com>, <vigneshr@ti.com>, <srk@ti.com>,
        <s-vadapalli@ti.com>
Subject: [PATCH 2/3] media: v4l2-ctrls: Add buffer progress controls for sub-frame functionality
Date: Sun, 29 Nov 2026 18:58:16 +0530
Message-ID: <20261129132825.4031308-3-s-vadapalli@ti.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C5:EE_|SJ0PR10MB5786:EE_
X-MS-Office365-Filtering-Correlation-Id: 144b61cd-418c-44c2-dab1-08df4e1cbf39
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
 5Xpcqjb0rgXt8W3NDIHwrzBsPMO8A9y6XYd7YuXrf9o6OymOcjSWizCJOVU5/4+tl7fwJoIkRhJCcjE7htoIRmTliAh3g/+qgG/LTij7pizyEYqDzYT49nEru9ATx5RH6NMZJTRq5tcKmqXSFpc/ZlKhSBPcfsdZQhJFlp5dOlbxZt91L9xlpuM8pHHqaer4X+mS1Uwy7wNApHr6zaKW281XGCaAq/7qatKfzxZbim9v31vDsboPO9024/P4vcklccRxD7RQR7mFBtD5zdPEzYehNf5b0KKgvuQsrRfy+3SXtlMlhKwsugWIDD3Th6vGpVdN9wyVsxAjK/N2AAa97y2D+UCQ7Y3KcPHtM7xJuzW8wo1z8wN6rSD5/5gRSVWKBPL7m2knynmQ+XNaqeU6e8H2lWd4EtZFyz4QnAcXzz9lUGvpNWeGwO/s8x6HB3OBWONfqeD+8yICg0/Htjez3UH20HRvR3vwGI/Vs7Uqk+emzZpOAhT1A6e6TG8cgffi9FKeGaoAQjiLqYZ5XzsD304IeVdxLL7WLLmJGIvEcEOWC3jd6swbqP0/ej9UstdDoDJUAhWRiFDuc0CjvejsjdY1uMkSF96e6/LUHFxJZBRY19wBziGRemtDOuLQcHaXqY5YpwXuKr/qrcpUzrvvGcv9vLcRke/ouSQb14+snEp9bIqJ61rGpznsDsy0BASXFBvhvtmuPr7aE34u1vxvPQ==
X-Forefront-Antispam-Report:
 CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 Bm2Hchrfh9dGF2xiaMi3Y49MmCq5PHRWcUCAp1gAR42O/AXZ27Nho8n7K5jQkxmJ3oVShyzdN8zlgklh4omjsfEIpMjzdGlGYw9CxdLjFXGOHbiSHz4ETi5eNW2hDe8lgM0BZaA3Rl/aAj7qOmZyOEELYuf2vICd56aqP5sfxOHBOQsfBvJTkJG5hPk1DU0M02N6VGnFxQlSXvhxuECQYmyyIoRXaTOTfNU/f+DmBqeBjeSdzXDFi7vxRfjISk/GQ90AbFdGgnMsSCMtKuGZBgnSsPbG5pqCtpCwsuwqbTHVJmvHWFi02VEzKY/CKi/Uxds6niWkz5lYS4AP3TvFgbhPpmAwYci4Zm7ofj7wBwvHWRaSjPtWgQiajnpwg+zhZF0BDOKLCHLpmJZNFhKrpYfWxGWlZ2cRymZZIziuxK1JsYUTPyDwuKWdkgp2jBAb
X-Exchange-RoutingPolicyChecked:
	LuwPyEvQTktW3RrBHzHZWqkujiJ69tUMOVvQIsYWJUnMsUJP2YYqsmPNEdmhqMU4CUxTNA4JfdrygYia18uk9hueBXy2IzwwDVsm/qEOMhUQCtY5tMgmts4zxSIo4LiOT9FnkQ6DJeAXUgjV1voO3qcY291vWRUhzxfW4bH1bOLT/QVT7H2gKvj7/I5EwRpX4EBdunlSyLOYitY5XCWippkHufLkzGq4AHh7cbBtxx3QWHJw/USp+vQYlW5Q3zMwPHIsTVTNXyXWq8408RNAzouYYD+KSCm51vOJDMOZBqEMcqkcdsTvPxCEXTTiXvnQgApDFXzYceDtXEP0pG2uAQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:29:08.2887
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 144b61cd-418c-44c2-dab1-08df4e1cbf39
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5786
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfX9so5fw/cmRaZ
 EFIp22G0sGg9omf4rEpFpUf5+rgysPNhb62D1pEBG3NAV/SKysYIhsH7ppd9A/0FcOi4hHxx6B1
 EjTiW0KHvn0i73QfaFltcKSssQhLjBQ=
X-Proofpoint-GUID: CrarqXw9y14TqeTozKX6ttO-lo0_v_2W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfXwjnMjln+qCvR
 HvFzguYLDytjnrKTl96+ks1Kx9tTQNGRLSHp4UM7wTEooVcxCUx0Io4cNk3riHkGVerz8jTwYHl
 Nk16rmMe27nf8O+/ii375B7HB8i+8sU8mSTtKz9/5J9tZb+9KJY7n8mpALiTnJUGnaRTS3+1cGE
 07PJvsW8US1HLkhq8flPjDkdyGfA1Ga8BI6RRtNlYip4Gr7Hp107ldxms1CCX9ibLnWTi52Tgt5
 QHVFhb+MdSfwFeZd8n5jadX6A3exqLYLI0+tJOykU5rp/3oyaQaQQfvmDYPVTdkpdMB75EIGNGs
 AdS5BwzoVvXmPOsmCT+dI8Owl7LjHnrZ7ajyArJZB5FkK0t86vrWQNHz+w69Vq5isIgTAPpDTEF
 FeOrpyCRJ8bFAEFUnK8BOloYwEM4kbyFOqlPEyxQlAx05QSV8Pq7cUieWPr7FOGgkSjNbvuKnS6
 pwkiT50dyusvGCAH90A==
X-Authority-Analysis: v=2.4 cv=a66lZkSF c=1 sm=1 tr=0 ts=6b0c28a9 cx=c_pps
 a=YlG5uxA/pALHGIum7WOvew==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=T87PJZhSmbUWIc8AUjUA:9
X-Proofpoint-ORIG-GUID: CrarqXw9y14TqeTozKX6ttO-lo0_v_2W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290053

The V4L2_EVENT_BUF_PROGRESS event is generated whenever N lines in a
capture buffer are ready to be consumed by a subscriber. Two controls
associated with this event are:
1. Number of lines 'N' after which the event should be generated.
2. Interval 'I' at which the buffer progress has to be queried by the
   driver to detect the readiness of the next 'N' lines.

Hence, add V4L2_CID_BUF_PROGRESS_SIZE and V4L2_CID_BUF_PROGRESS_INTERVAL
controls which respectively correspond to the controls described above.

Since the event is generated by the capture DMA engine and not by the
image source, the controls are not specific to cameras. Hence, add them to
the user control class instead of the camera control class.

Signed-off-by: Siddharth Vadapalli <s-vadapalli@ti.com>
---
 .../userspace-api/media/v4l/control.rst       | 21 +++++++++++++++++++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c     |  2 ++
 include/uapi/linux/v4l2-controls.h            |  5 ++++-
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/media/v4l/control.rst b/Documentation/userspace-api/media/v4l/control.rst
index 19372bb32c4b..7dcf7c80a0d8 100644
--- a/Documentation/userspace-api/media/v4l/control.rst
+++ b/Documentation/userspace-api/media/v4l/control.rst
@@ -316,6 +316,27 @@ Control IDs
     set the alpha component value of all pixels for further processing
     in the device.
 
+``V4L2_CID_BUF_PROGRESS_SIZE`` ``(integer)``
+    Granularity of the :ref:`V4L2_EVENT_BUF_PROGRESS <event-type>` event, in
+    lines. While a capture buffer is being filled, the driver queues the
+    event each time at least this many additional complete lines have been
+    written to it. The event that reports the completion of the buffer is
+    always queued, even if fewer lines were written since the previous
+    event. If the value is not smaller than the height of the frame, the
+    only event that is queued for a buffer is the one that reports its
+    completion. The value 0, which is the default, disables the event. The
+    control is only supported by drivers that generate the event, and its
+    value cannot be changed while the device is streaming.
+
+``V4L2_CID_BUF_PROGRESS_INTERVAL`` ``(integer)``
+    Interval, in microseconds, at which a driver that has to sample the
+    progress of the buffer being filled does so for the
+    :ref:`V4L2_EVENT_BUF_PROGRESS <event-type>` event. A shorter interval
+    reduces the delay between lines being written and the event being
+    queued, at the cost of a higher CPU load. The control is only supported
+    by drivers that have to sample the progress, and its value cannot be
+    changed while the device is streaming.
+
 ``V4L2_CID_LASTP1``
     End of the predefined control IDs (currently
     ``V4L2_CID_ALPHA_COMPONENT`` + 1).
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-defs.c b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
index e062f2088490..e9bbe40e8d33 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-defs.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
@@ -831,6 +831,8 @@ const char *v4l2_ctrl_get_name(u32 id)
 	case V4L2_CID_ALPHA_COMPONENT:		return "Alpha Component";
 	case V4L2_CID_COLORFX_CBCR:		return "Color Effects, CbCr";
 	case V4L2_CID_COLORFX_RGB:              return "Color Effects, RGB";
+	case V4L2_CID_BUF_PROGRESS_SIZE:	return "Buffer Progress Size";
+	case V4L2_CID_BUF_PROGRESS_INTERVAL:	return "Buffer Progress Interval";
 
 	/*
 	 * Codec controls
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index d17e41d51d2e..4e05f63bcf12 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -110,8 +110,11 @@ enum v4l2_colorfx {
 #define V4L2_CID_COLORFX_CBCR			(V4L2_CID_BASE+42)
 #define V4L2_CID_COLORFX_RGB			(V4L2_CID_BASE+43)
 
+#define V4L2_CID_BUF_PROGRESS_SIZE		(V4L2_CID_BASE+44)
+#define V4L2_CID_BUF_PROGRESS_INTERVAL		(V4L2_CID_BASE+45)
+
 /* last CID + 1 */
-#define V4L2_CID_LASTP1                         (V4L2_CID_BASE+44)
+#define V4L2_CID_LASTP1                         (V4L2_CID_BASE+46)
 
 /* USER-class private control IDs */
 
-- 
2.56.0

