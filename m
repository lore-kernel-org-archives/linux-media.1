Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795958970;
	b=QKJ3bdh7ahbHR8E2BEyDaBGQT02IlIkAfqB+bX+7HoKseLsZnM8f3/7JJDqGViIe141P
	 NuV60Nn5UuWzMg1ImhplbtBO1rDrOjqgyRv35gzdSxzuDt0qjeYZFP8JB8++D13yXid41
	 Aao9BakeqToHWfxA1b2fFh2ScVD+Lxhk5ALnqqS0stxbQY9LiIuuWF7ZZIUF7RiEBvE7h
	 +S12kF+2SMD1MLxZj1IIGWbIFgrovD3WSKQWrKBbgHpS7xjxdC0OA6Vhtkoi6CGbybV+M
	 tceZdiGvM8B1Crn8/qyLhskfpq2soI7Q+LaDEiQpkDLgHXehLpJplsOlV46Wt2ylX4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958970;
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
	bh=jsZ0pLCrZXH4kjYBxcNyxsx/lHVJGxHER+LRKHGoSWg=;
	b=jsMNm0/nLEne4ZeCanTzvX98K9rnwgUrEiXaZlnaAnvZnt5I8hW35ClqlqLsBSeHJEHe
	 UKRw+mACXGVRBqjMsgHkwlT2q4dqVXIN9BU6l7xvNhoAQzXvy3KXxJAgBhtzqO8gLX+GQ
	 xyXahUnxAm81FrFado4wc/VEPh0bI8oYA83/ThLPLnD03f00mYzmRWaadyIqep+yFPhf3
	 HLofQqograT1QrrYc0qXQ/UdsSCTKBUV9ppsy2wo2k7LIqDetPED/I/QXaLe2NwTLS3Vg
	 +uaKmfD8Xw8Qc7tm3BG0j67wi8/ftTbABEyHw+FGGP14xEHFzHmlBfLjVj8RidmPsqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L1JFrqVi;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=M+erB37H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD25606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 13:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD25606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=L1JFrqVi;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=M+erB37H
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6ATALRE22889445;
	Sun, 29 Nov 2026 07:29:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=jsZ0pLCrZXH4kjYBxcNyxsx/lHVJGxHER+LRKHGoS
	Wg=; b=L1JFrqVi2EDKJv5jJiZSg/RXHCOyiJ13S9STqsEwphMgGnlz/2ejMrqNX
	NsOVX5Y7SXe+qdfuj0o3+Alc8Z68E/qzoataQ6z22hHd+rwJa2A+MzK6Wd2v5min
	d3JcZHRlWZ0kXno7EhersmFJ120vhvjP7K1SWB2q2Rt5GjnHRne19Qu8CeKaP40G
	EZ3BTcSu6jWdn1LW6VG5RVgtjCO/3A5uIRTqWV10GGpNMOWPOS1/DQ04fE5JL0Ha
	CAbqyVp44IsolgAyHlEj7qnowrjfR7x0bktcRiyGTXThjLHrRUHc306rGzV6sB1o
	x9cgWJP3Va0qyVUKlK+AV544PmWXQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010037.outbound.protection.outlook.com [52.101.201.37])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j8gus8j3d-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 07:29:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zVUmtJn4CrnoEl1ozYt56dkcxfVPjZrKEqTBpMNffmHnkHDwSQJ2dPFC78u1lX2IBUmvutNFipoQwWyRhBDi62ixW14AaZ8FpWYM/tjfDCoD9Walz1d8QusWR39k9RIrCR9bzAzYKsiOtXVRk87TY9XTpfXxlvddqDMg3idPWY6gFZDDZRFAzfCnTorcKVmZA/XlEePkJYbYxntYLa48svv/17AHc1vjpIvLf0uHffv0EEUjmm1txMC1K6e25YmrIm6vNTc9b1/BcNg18GLL9yQDWCeZIQwtSd7JLa1FJ9M23YtP/TM9lnvvJ5H4pqaEnfzqe6TjH0pwUU6QcH88XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jsZ0pLCrZXH4kjYBxcNyxsx/lHVJGxHER+LRKHGoSWg=;
 b=xEGgvl3ZzHrqH1NOejD7714JMvSzFetkv6J8m23HCfmuM4WNmgogsgHb9zeMRWZ2S2RX/hXQT70H9U4VYcduMKxN4Ij5pXeAe7mT6je5XMDSVGs9kBXfmzgpB9E/EBvnNt5B6pzEsbfargXrCSKACP1P7mevURP07DRJOAtc7EB5HmxIzRlmuulkdEJM2xA5uwbgU4X9mktpARX2ydE+8+LKXjcGmrdnED3QpsMEAR+aEG2yc+yzmSGkq6V+rVUW49Ar+7H+QhdvFFgyw0+CANWyqA47feqrbs41BNyFKphU7Sbqw7e+4cwlnsgNlqbbpuS7u75gE0QDFs36MMD3YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jsZ0pLCrZXH4kjYBxcNyxsx/lHVJGxHER+LRKHGoSWg=;
 b=M+erB37HmQlAizRD7e6W/VLfAjEwzAIb5BZZPJ863zuRcwpe1wt9dL0eR4/MomSXFE8LMC28sl61wX0GBzE/IB2rM7GCdz+OjM2B5P6nq6wYaJe7U0F+2VXua3xcjqtB2xPwScTDAB0DISx7d+3bUoM2Uq1ceHpR5pCQBHj+vU0=
Received: from BN0PR04CA0136.namprd04.prod.outlook.com (2603:10b6:408:ed::21)
 by DM6PR10MB4251.namprd10.prod.outlook.com (2603:10b6:5:21d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:29:13 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:ed:cafe::61) by BN0PR04CA0136.outlook.office365.com
 (2603:10b6:408:ed::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 13:29:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BDB.mail.protection.outlook.com (10.167.248.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 13:29:12 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:35 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:35 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 29 Nov 2026 07:28:35 -0600
Received: from toolbx.dhcp.ti.com (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6ATDSQVp2337407;
	Sun, 29 Nov 2026 07:28:31 -0600
From: Siddharth Vadapalli <s-vadapalli@ti.com>
To: <mchehab@kernel.org>, <jai.luthra@linux.dev>,
        <nicolas.dufresne@collabora.com>, <detlev.casanova@collabora.com>,
        <hverkuil+cisco@kernel.org>, <sakari.ailus@linux.intel.com>,
        <richard.leitner@linux.dev>, <jackson.lee@chipsnmedia.com>
CC: <linux-media@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        <devarsht@ti.com>, <vigneshr@ti.com>, <srk@ti.com>,
        <s-vadapalli@ti.com>
Subject: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report progress of capture
Date: Sun, 29 Nov 2026 18:58:15 +0530
Message-ID: <20261129132825.4031308-2-s-vadapalli@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|DM6PR10MB4251:EE_
X-MS-Office365-Filtering-Correlation-Id: df57d20e-f087-41f0-cf8c-08df4e1cc1ec
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261102124527099003|261102130727099003|261009223027099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
 qiS8dNBUFoGYdL+g1dMSwIGABXWQG9RCgSklo4eWEtJw5Gfny1Eezbqo5SERXAOpn4T9hgLRtuaPFIMF+CGzL6TmKDlFBNceCbNWdTLNYYb7++0lT5dTF+BL0AoDDuubm6nfoacv4E9fYg72U5zzuelj0Sw0+zryD0s3MdZ8WyOABtjEytrWSBI2jSmR6PL9Iw4guLw2K5nGvQfEZMPXXoAvjJYseZ66rM6Lf2gERiju76tLrmKaNiqc41MdHPR/0DHhscPJ9zypZJMQPSUJyvWE/NUYVIFN9oWnWNIxuevDbmKtYQzozcvZFTNPXkEIs/gP764QkZjbfoDyIXY9acp3rZc8HdB4kzHo8AlUJ1Aopcf0YoIBxEiL3O1fPUB8CjM01mhXp56bATk/OkNkjZxX1n8+oSLR4IDd6jUZOctQRtjzq4ct7bnANxJ7BTJZLoieTKeRpTwjiH2IAAz2AmeReySN1cgzdZ3ZflWhW/0fsbSDsNvHA2n/zwBf6Qt9eFG12ZeR7vaN6L0V5RxTpTU8pUP28ziXgPYSAv2wrdz/38H2udS1Ei7IFfL3b97aF3JFo51ejjfldKlRvrVbgoJW7k1K+PrupYXbP12wRhRE2841bR2dpwGFseIgUkppu6j8fZbEFrxd+u5/TfOS+3Tq/oR5lBARBFcehe6+pWs1ouAFi0wrQ3KeTJrKUhuJItAEAnTbEBEbOMPi9jVydg==
X-Forefront-Antispam-Report:
 CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261102124527099003)(261102130727099003)(261009223027099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 bOaBUYV8kG4a93MRk3+yFyJRVrYuGXW5LncrM3fYYC83xRU8hEMce25sp4JEHgU/hhBQoqUDMtTVZpCVVmkFFDLfzl22rbMfyQcbycIbGALSwta1D2201UxF8goeWwkgUdsT4Fo9JCti/a32/6Iy3NPqH1p7YJs0rDMouuB8qQHnKL3dz/h9fS4ffnm4xYxEROOvlck8f9CqDInMHRoefiQw8NnWtsBlB26zx+UK07Kb/PNUjYar0X7uJro+RN717xsa9cgcSvJ2s4CQ+uYGc5TmP8phCTSzzRc62uEthXeGqpFLP993ShiAHxMGGqAHxNpJvEJATegjhtJsijamedVEqOJUx2DndSA8HZomQkNNYZNdUSTc6X1ycxKfFNBUHV4EisxXND6M9+UHeMq6gtS1PNvILWASS9rS6UcjsE1vaj3SFY03Viitto8T+/PD
X-Exchange-RoutingPolicyChecked:
	FD4552SfcmKBmKkJSfFzZ8/AyFScVfwFSTb7hmMs5wqKp9hjcVshr+PtvWDGpCOjWSB3Ba7+QH/Ltr4FV21NQBclFVIuJHMGPfu4DhrdnQpn2lVodK7Rg3IDWGdoNxr6AmD2ghTYMaQpJeZZ28QxcD/QTsAGQ6AdOQO2tvq8HzCDmFO7H2t8pRNavU44io4ycqxm8EtDziPODQ+aE0+Rn7WEGFD7X0gOkyYvR2cJ63v7kcXr45Bj30ACrntRuNZy8zwKsx0t16M4RkPQ5gV0lP+NqZeTQmnnIeGkBN33mrQZoxqPV/pNPlRYSWpexIHFoUCdVo9ZBrjAcrmiiyHnhw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:29:12.8337
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: df57d20e-f087-41f0-cf8c-08df4e1cc1ec
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4251
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfXysAMLEigPeoa
 8OjZPwfDwmFfTS7Nr4niUg2Ff9Hi9f3NqQOOI2T+Wrjh1rVG7usHAilwCTSMlfhUZaBQPI2H0LK
 s+bQJmMDmEvC4Jh5qzWC+Q/EjKUpeTY=
X-Proofpoint-GUID: 3YEKKHUrXWcdegcj_JkhdACDeZT1F5Sp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfX4QXfMvAXyGfi
 3CFGb3DUfhTloL/n4crWJQamxaodL8yAUbakTLR7nwHRjPZUNqctY+ZF2HlivaRU9nVwP/+0zml
 5rpsExpBUXl05iSvpOLs3YwFYhH102ErI5FUJe1WdlpGQa8n7P9s9h8iAcBIT8ltVFLhZHsSK3m
 pLAsHKSI2+ut9dXsyAe+p+bg8+80wGjx5w8cw6ZFoVc+SGP8SsT4wKlFg19+Y+UY/omzAL7h6bX
 hyap7zZChjN93N6Fc10EdraJgg9gueC5XncGg1pBg/7kgFuE4+Uqsqb5DhuMqX+9l087qqxZT6l
 isGwqmik/ratfXldbmU2lyIclRP2v/jMhPRRA2GYtq7Q3QSmjGyPrZ2cafYN3dWIYShKgo7xcvB
 oT3HrkDwKTAhLq+MORO8S9Zc9jLAmi9fSvtsFhEYE2QI53sxm+A1s/OAfiJyoo1YZWmcf0lGxWA
 8blEN6hw73k7LCLU42w==
X-Authority-Analysis: v=2.4 cv=a66lZkSF c=1 sm=1 tr=0 ts=6b0c28ae cx=c_pps
 a=fIWvqWWOoOps8dVAlNTpGg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=P5yA75MfJBsVBGNclcMA:9
X-Proofpoint-ORIG-GUID: 3YEKKHUrXWcdegcj_JkhdACDeZT1F5Sp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290053

A capture buffer is only returned by VIDIOC_DQBUF once the whole frame
has been captured. For low latency pipelines that want to start processing
sub-frames (group of lines in a frame), there is currently no way to
identify how much of the capture buffer has been filled. This results in a
fixed latency overhead corresponding to the frame-rate because the
processing can only start after the entire frame has been captured.

Add V4L2_EVENT_BUF_PROGRESS, which reports the number of bytes from the
start of a buffer that have been written so far, thereby allowing
subscribers to determine the valid portion of the capture buffer and
start processing the valid sub-frame. When a buffer is completed
successfully, the last event for it is queued before the buffer is
returned by VIDIOC_DQBUF, so a subscriber can determine the end-of-frame
from that event alone.

The event payload has space reserved for future extensions. The bytesused
field is only defined for queues of a single-planar buffer type. This event
is generic and does not depend on the format.

Signed-off-by: Siddharth Vadapalli <s-vadapalli@ti.com>
---
 .../media/v4l/videodev2.h.rst.exceptions      |  1 +
 .../media/v4l/vidioc-dqevent.rst              | 74 +++++++++++++++++++
 include/uapi/linux/videodev2.h                | 18 +++++
 3 files changed, 93 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/videodev2.h.rst.exceptions b/Documentation/userspace-api/media/v4l/videodev2.h.rst.exceptions
index 6182b4e2d2ee..b02f5dd07cab 100644
--- a/Documentation/userspace-api/media/v4l/videodev2.h.rst.exceptions
+++ b/Documentation/userspace-api/media/v4l/videodev2.h.rst.exceptions
@@ -524,6 +524,7 @@ replace define V4L2_EVENT_CTRL event-type
 replace define V4L2_EVENT_FRAME_SYNC event-type
 replace define V4L2_EVENT_SOURCE_CHANGE event-type
 replace define V4L2_EVENT_MOTION_DET event-type
+replace define V4L2_EVENT_BUF_PROGRESS event-type
 replace define V4L2_EVENT_PRIVATE_START event-type
 
 replace define V4L2_EVENT_CTRL_CH_VALUE ctrl-changes-flags
diff --git a/Documentation/userspace-api/media/v4l/vidioc-dqevent.rst b/Documentation/userspace-api/media/v4l/vidioc-dqevent.rst
index 8db103760930..1421ccadab8e 100644
--- a/Documentation/userspace-api/media/v4l/vidioc-dqevent.rst
+++ b/Documentation/userspace-api/media/v4l/vidioc-dqevent.rst
@@ -64,6 +64,9 @@ call.
     * - struct :c:type:`v4l2_event_motion_det`
       - ``motion_det``
       - Event data for event V4L2_EVENT_MOTION_DET.
+    * - struct :c:type:`v4l2_event_buf_progress`
+      - ``buf_progress``
+      - Event data for event ``V4L2_EVENT_BUF_PROGRESS``.
     * - struct :c:type:`v4l2_event_src_change`
       - ``src_change``
       - Event data for event V4L2_EVENT_SOURCE_CHANGE.
@@ -182,6 +185,50 @@ call.
 	the regions changes. This event has a struct
 	:c:type:`v4l2_event_motion_det`
 	associated with it.
+    * - ``V4L2_EVENT_BUF_PROGRESS``
+      - 7
+      - Triggered while a capture buffer is being filled, to report how many
+	bytes from its start have already been written. This allows the
+	leading part of a frame to be processed before the buffer is ready
+	to be dequeued. This event has a struct
+	:c:type:`v4l2_event_buf_progress`
+	associated with it.
+
+	Events are only generated by drivers that support them, and only
+	while the ``V4L2_CID_BUF_PROGRESS_SIZE`` control is non-zero (see
+	:ref:`User Controls <control>`).
+
+	Within one buffer, the ``bytesused`` field only grows. When a buffer
+	is completed successfully, the last event for it, with ``bytesused``
+	equal to the ``bytesused`` of the buffer, is queued before the
+	buffer is returned by :ref:`VIDIOC_DQBUF <VIDIOC_QBUF>`. This last
+	event is always queued, even if fewer than
+	``V4L2_CID_BUF_PROGRESS_SIZE`` lines were written since the previous
+	event.
+
+	No last event is guaranteed for a buffer that is returned with the
+	``V4L2_BUF_FLAG_ERROR`` flag set, or for a buffer that is returned
+	because streaming was stopped with
+	:ref:`VIDIOC_STREAMOFF <VIDIOC_STREAMON>`. Events that were queued
+	for such a buffer have to be ignored. Applications must therefore
+	consider :ref:`VIDIOC_DQBUF <VIDIOC_QBUF>` as the authoritative
+	indication of the state of a buffer.
+
+	Events are dropped, oldest first, when the application does not
+	dequeue them in time. Lost events can be detected by a gap in the
+	``sequence`` field of struct :c:type:`v4l2_event`, which is not
+	related to the ``sequence`` field of struct
+	:c:type:`v4l2_event_buf_progress`. Applications must be prepared
+	for intermediate values of ``bytesused`` to be skipped.
+
+	The buffer remains owned by the driver until it is dequeued, and the
+	driver does not perform any cache maintenance on the part of the
+	buffer that was reported. An application that reads that part before
+	the buffer is dequeued must make sure that its mapping is coherent
+	with DMA, which is not the case for memory allocated with
+	``V4L2_MEMORY_FLAG_NON_COHERENT``. For buffers with memory type
+	``V4L2_MEMORY_DMABUF``, cache management is the responsibility of
+	the exporter of the buffer.
     * - ``V4L2_EVENT_PRIVATE_START``
       - 0x08000000
       - Base event number for driver-private events.
@@ -309,6 +356,33 @@ call.
 	automatically assigned to the default region 0.
 
 
+.. tabularcolumns:: |p{4.4cm}|p{4.4cm}|p{8.5cm}|
+
+.. c:type:: v4l2_event_buf_progress
+
+.. flat-table:: struct v4l2_event_buf_progress
+    :header-rows:  0
+    :stub-columns: 0
+    :widths:       1 1 2
+
+    * - __u32
+      - ``index``
+      - The index of the buffer that is being filled.
+    * - __u32
+      - ``sequence``
+      - The sequence number the buffer will be dequeued with.
+    * - __u32
+      - ``bytesused``
+      - The number of bytes from the start of the buffer that have been
+	written so far. This field is only defined for queues of a
+	single-planar buffer type. A driver that generates this event on a
+	multi-planar queue has to document the meaning of this field.
+    * - __u32
+      - ``reserved``\ [5]
+      - Reserved for future extensions. Drivers must set the array to
+	zero.
+
+
 .. tabularcolumns:: |p{6.6cm}|p{2.2cm}|p{8.5cm}|
 
 .. _ctrl-changes-flags:
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 5373dba640fa..a019f481167e 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -2558,6 +2558,7 @@ struct v4l2_streamparm {
 #define V4L2_EVENT_FRAME_SYNC			4
 #define V4L2_EVENT_SOURCE_CHANGE		5
 #define V4L2_EVENT_MOTION_DET			6
+#define V4L2_EVENT_BUF_PROGRESS		7
 #define V4L2_EVENT_PRIVATE_START		0x08000000
 
 /* Payload for V4L2_EVENT_VSYNC */
@@ -2611,6 +2612,22 @@ struct v4l2_event_motion_det {
 	__u32 region_mask;
 };
 
+/**
+ * struct v4l2_event_buf_progress - buffer fill progress event
+ * @index:		index of the buffer that is being filled.
+ * @sequence:		sequence number the buffer will be dequeued with.
+ * @bytesused:		number of bytes from the start of the buffer that
+ *			have been written so far.
+ * @reserved:		reserved for future extensions, drivers must set
+ *			the array to zero.
+ */
+struct v4l2_event_buf_progress {
+	__u32 index;
+	__u32 sequence;
+	__u32 bytesused;
+	__u32 reserved[5];
+};
+
 struct v4l2_event {
 	__u32				type;
 	union {
@@ -2619,6 +2636,7 @@ struct v4l2_event {
 		struct v4l2_event_frame_sync	frame_sync;
 		struct v4l2_event_src_change	src_change;
 		struct v4l2_event_motion_det	motion_det;
+		struct v4l2_event_buf_progress	buf_progress;
 		__u8				data[64];
 	} u;
 	__u32				pending;
-- 
2.56.0

