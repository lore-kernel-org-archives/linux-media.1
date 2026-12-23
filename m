Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798008373;
	b=khzgF1zbC1fLU6R0LKS94jEWczgZH4TX7VF4DNZsfv+dgUqQP7TK21tiqXUgx74oYK4e
	 qPYq4AKQ5SQDingHPVrqrgJ+EPuloNHaVecgVEh7kRjRoew/LEU2F6hEPXzfJ2Wx7aD+r
	 YtrcgMfDu1btdk44Lu7AO8GvFFtfOSDj2MIyaUb/322fA2l+4onTjtMm3Q/pOPbWWmaya
	 nd+qVlFhY9Y7jJOhQ6kHq156LxIbYklOARhhqkRHQFT+jr0RULcd9f3ApyaXoLZdQKhmY
	 B1gj+2KonQmwOYaQ3E2aXD8822F5vgmtuZ0vJ0RO3kfVXjv7JP4b96YN3ubMstcvfSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008373;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2su0BGMIalJfeOwa9hmWBc1BNftJfswiz4iNAxAH1+8=;
	b=KtxWzGPF2ZJMpj8sVnR4trUHbxcv1699sB9/CNKkmqw+Nnc8I9oGPRBLqscJRVTqmYEP
	 jGHwQ5erU2oEAOqv3AhXcaSB/rPjUVLR+ASNz3ur5FhfYK1ANApYQZApat7flxiGq7AFi
	 MhDLN9UoDk0LxE4zNawv2ToNMM+lCFPXkBkooNrhWEkBsFfcULTALKWngP3Y+rzKYH8mF
	 cMkhD84/DzZaw0hve4Ouy9MxERmH3K45OfO7x56vqOzO83bVzfho85kL9tLuVrIipsQZ6
	 ljk2/5gN3LtqfK+bs42BgMrd/1UaZ6AKTC7dn27Go1LKirvYEoYArR5v9ecPE/KOMvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DZvl54r9;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=onl5NJcm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7F8606A337
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 06:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7F8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DZvl54r9;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=onl5NJcm
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN42boI796336;
	Wed, 23 Dec 2026 00:45:57 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=2su0BGMIalJfeOwa9hmWBc1BNftJfswiz4iNAxAH1
	+8=; b=DZvl54r9eEBdfLlMa6/jh9IdO6tLNhQZVIXQwI38ITwAHqnrdaVkjjZ4l
	SpaMbB4ll2xUEwAEnjbLEzbSP8yKBpgJTLJ+EC5scYd9KgF1L4SkgdR043EP8Go/
	iXJGWAfRQ4fqtoRe01Uh9vz2hVf2PO8DtRToQ9cTzHMqmcVToJFjzntEPq0qWlY2
	Bmu5v8A8xwiv9WXc6XaSkTzpOV1H0FPyaAaRoWm+gym6g2VzQU0lwb712jUG1g0E
	h/kvVzdncSQTRhl3b7jCz4WHgDT8wEmVVmeqD24wSNSnwO1xV/4NQx4bABzcu9wJ
	S4WtZKZoo5VmCiOSo2vEuI/t/iDYg==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012042.outbound.protection.outlook.com [40.107.200.42])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqpmj5sfy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 00:45:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uFe+JAMzcPfAe0J6aScwdq2eD3G7kGMAe42ZhXVpeIpaaqiQ+fgf3Dm+nwcJLTSFh9YTHleVmQ8jI1aluaO287QxCVhV3eyxUj3JyRDuF0Mrl8h2pK0y8y0Qge3NH2GqVWvIR6VCKSHi1iWX0f6odEefw0Ybh4LyAAOH4sl56UZ7shpfirkL6V+1nOJn/H0KV47PSKnb1QDMtEVyw8Haew3kJR2BN4WAmmsglEDWzvNNQQCn2PiL6tjn9e5RlOHx8UHvihVGgxRN/jGk047fwuwtSmVv03j2qJRQmHi+9C4SwZS8hRHY+WWFNW9nwzBVUPQSKu8FOflIWORdUcb5Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2su0BGMIalJfeOwa9hmWBc1BNftJfswiz4iNAxAH1+8=;
 b=T1qyvj8euSQEylhr0KUv8M+KV4PpRqonArq92Jus6ubGsuAEGqTKH29XRKvvh+UoESeDERPn5/j4Pl2nwYjsMWhmSvzKpfB07OfZg6kxdUcTfUV6///DPujy9Xpw8jSl679cKPIon8qdpUOBsqRDvP1dzAbg8DCcgqQA5mJBxvRen1U95si6m3ZmuoVVZsZuW2LP7yujSMZjIHzqYuGan2cN883IlhbzhaHnZzSHuNqofR8+XHubX01fKyS+4erGxvv/QQINGwUzsWl/XnjTeGpaRh5AtQPULfrWDtzNd3h1aInzRmHCXp/Xaa8Vws0xwyOv8c9//kZ0V/6ugpODXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=baylibre.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2su0BGMIalJfeOwa9hmWBc1BNftJfswiz4iNAxAH1+8=;
 b=onl5NJcmLeSC3xTWIjcA5tcBeDmvu4tn2kyMdhrSMexogrlglJzWb9qdWcZMjU8ZflqDi/7VgTRkCXHWWSMOGrjACyi5k+0XpxTmjSXoc1EGH9/38f49k4VZnObSjowXdbhfKYBLsINhX96sL8iWptetHuVKLxFcJgxSfvrINPw=
Received: from BL1P222CA0027.NAMP222.PROD.OUTLOOK.COM (2603:10b6:208:2c7::32)
 by PH7PR10MB7036.namprd10.prod.outlook.com (2603:10b6:510:274::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:45:55 +0000
Received: from IA0PEPF0000003D.namprd03.prod.outlook.com
 (2603:10b6:208:2c7:cafe::47) by BL1P222CA0027.outlook.office365.com
 (2603:10b6:208:2c7::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 06:45:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 IA0PEPF0000003D.mail.protection.outlook.com (10.167.249.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 06:45:54 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 00:45:38 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 00:45:38 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 23 Dec 2026 00:45:38 -0600
Received: from [10.24.51.219] (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BN6jZAH1409886;
	Wed, 23 Dec 2026 00:45:36 -0600
Message-ID: <8b89c274-e9e0-40cf-a408-774152daaa26@ti.com>
Date: Wed, 23 Dec 2026 12:15:34 +0530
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
Subject: Re: [PATCH] media: ti: vip: Put remote subdevice fwnode after adding
 notifier
To: Minwoo Choi <binast.c@proton.me>
CC: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Benoit Parrot <bparrot@ti.com>, Dale Farnsworth <dale@farnsworth.org>,
        "Sukrut Bellary" <sbellary@baylibre.com>, Udit Kumar <u-kumar1@ti.com>
References: <47KO3eYYtYoQxjuX5_i2NbMPdLI-xoB1LVZrvILEqG-Bzu7J1IKPmPeCOePiB85QcXDeWg5Sx2HwuIVsGXqGJaszegU0WRgu6YwqI8ooxV8=@proton.me>
Content-Language: en-US
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
In-Reply-To: <47KO3eYYtYoQxjuX5_i2NbMPdLI-xoB1LVZrvILEqG-Bzu7J1IKPmPeCOePiB85QcXDeWg5Sx2HwuIVsGXqGJaszegU0WRgu6YwqI8ooxV8=@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003D:EE_|PH7PR10MB7036:EE_
X-MS-Office365-Filtering-Correlation-Id: 99773eac-9141-4623-cc4e-08df60c06471
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|56012099006|3023799007|22082099003|18002099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|261009220027099003|261009223327099003|261009221227099003|261022105027099003|261009221727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	y+KGvHJ+Si3aILrE9E1sfqyKoDPzT6IIhdRQFKdoZyf3hwSmvUJdlJKgWEyhfZxH8GdE/R8VVmGYGzOZt57RYpx2XlMm04lZ6SGIfZPEGTYxdA8p8Se1E1VHNWACiNLJ9tNDKGGO9GLQBS0wMLeFI7yYv9UWWkd//0Aw3fhA5vK7EwKFozNlJjGvzYag6WlZBMj5QgqPvZXu9LZ2CLFlpP4HiOpedzgMy5oUBH/vBLmoCekLRSusDyAYPBpxiot1zJ0/nvKPB4FNQg+un2eGyu1mFVyIV7tJrDUPPHCoj45ZtQQJACdyzBEwVpc1v7nA5WznIwnXx3oY3joydsyUNwWAvb/ZuyEXGP3J5JmZd+teMJlgcWMAMaclznJBsgOwb63/j/9M2wVv9KlUlK3a2n/7ADxtKuCh1r5Yc8JenBX9ckNnQ1F6vIQlcPfXO5kg8MzkHhv3kM/0QEtb6bgBzXGiiOEaB+aTuVOnggWGtbRv8AyrpTwZ8NgJ0JlsO67Zxg8WJ5vP3JqYm0QWuxyeYxVJvwrvENdKIKJZyMRoEQaae27viXMa+/TjWVKIn/54mLAY29+jr0OCantzJolrAiYE4dfGEa9kRxlw8yFXeLY+PoULiiOKHAiK6OtZ3Be8AEnNx8mbFBn9DwJjogQ6My3VdspWakpMAQdnjOfXlvnfKbqT8hMf+u+ogY4plo/pQyH7ji8Ai4B/j12kCFKxdw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(56012099006)(3023799007)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009220027099003)(261009223327099003)(261009221227099003)(261022105027099003)(261009221727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iKS8SLUnVD19iFQPTwmtJLl1a1dDY7oYRWXRUXEeDZ0ex0o+Z3dsyow2HgcFlQNNjUI7OgrxYTZUaNjsncGFmZsp8z6sIs06UabmJia0Bz1cgaVh92yIoECclaC4wqripJp58t69wGOZdNyGtzoGr3fxLPbJF2MhIHytGy3LTaqxLRB1ctXkDp0EnuyO57FpOWXM9lLoY89aClibMc9n9fKkMrXRfpUAkH643H/g5ooNcykqKgLGHYQPHPh13RCkArtIonsfqFauvZihXcEEm5xASTSxpLsiR5OMyykUNI2NvWS9ZkJsL90NZvOAdSuA5cHfpm9xjlnIG118kHTaLj2nOt7KgG/uC4t+BjnIXeoT/hgOjdLeiU+pllCjHSwRQWJRVU8kI8IaZACnSmIRw7loxezKXmVZFVUkLcy9lyWOFKlTWFwt+muqGQT8wEl6
X-Exchange-RoutingPolicyChecked:
	TqS/8rwZYHUXeNLFEs6ROj4ishssk/G6YBCgLJolL2absK1t+xCpV+asSdcnr29kjw6xMScrSszlJgSX99gKNgTZswQMq2FaxoCyuXtxmw4wlbGghRs3eSTxSoaofDA/S3yMnxKY6Dlfw0p76iWdjh3g17v/F94I318owlfV4OqBxnXenmF6NIL4wsIPA4P+LRkc8jfQ3We04WX5AQhbTniQDERIk61Q1Wqt72KOe1MisLfEgifMDOp8bKkwPd8qz/HrM/E3j6+lgcfnPfz7ihv5bBVjrnI1QhfQ/XGfZq2EgfUvCvJM3ygHmLbThuGGKIk68keT+68ullaQJTDWGw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:45:54.3797
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99773eac-9141-4623-cc4e-08df60c06471
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF0000003D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB7036
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNCBTYWx0ZWRfX5aPU1ju7REPx
 tPi18LvvivA0Ss32Cbbuv8Pb3CErYeImGd4f3K/GOoZnSkpY4W9aeMDuGE5AFmpZOxb4mIonD7i
 eXB3rJpKW/MNcYLFCOrUMCrFZuxLsL4g8z6QrOw91pTzkcQN0xE2XiFBQ0434sHTZ7HoEJFSCt9
 +tcYmhjVPCZ5z4yq754kz0l3SvP7KS3sMz9fQFGEZnS//9vfaIAeezAytB+CJ0HZsfnUTwkFM59
 9g/PU61D9Mnulg/qXBdufcvA2vSnSJ4W5IK/UKtwLgnEIQkl+gNNyPEky2BxaESAXQ6ocPwTZnj
 PvsquXN7RQx5ostSVhUbBTv3jr7UnT8ksLySEiJuLaafKUIdKxzS4fsHLD9ZUADuAFf/Rj/pt8i
 1IcNpceC1plaZIt+DQwmC3VJC6S3dXQO7axKjBV/k9jVm5uv/cvhInZaMZAUrHuIbJ4t84Mo6Xs
 tbWcPSuDeLSC3FSfrCA==
X-Proofpoint-ORIG-GUID: qlBRTL4v4UA7bjLvmbr8R4d3VZf-yWZP
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b2b6e25 cx=c_pps
 a=YY8tFW9l/ybvwHvNOAc4kQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=hYJiSHfU9J2zg1Sym-gA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: qlBRTL4v4UA7bjLvmbr8R4d3VZf-yWZP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNCBTYWx0ZWRfXwc3x40UzdR5W
 78hKqpl/VGqPB6LwToPsfrtBU33h/42nMxpwGnqL21t1N56O29SE0C1XGRZeZ2jIhyMA9R0TPNE
 CZmJeoqBQilI88XhZeWgSnhH+13MZo8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 clxscore=1011
 phishscore=0 suspectscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230024

Hi Minwoo,

On 16/12/26 19:20, Minwoo Choi wrote:
> vip_register_subdev_notify() gets a reference to the remote port
> parent. v4l2_async_nf_add_fwnode() takes another reference for the
> notifier, but the original reference is not released on success.
> It also remains leaked when notifier registration subsequently fails,
> since notifier cleanup drops only its own reference.
> 
> Put the original reference immediately after it has been added to the
> notifier. The existing add failure path still releases it itself.
> 
> An x86_64 QEMU KUnit test forced notifier registration failure after
> the add. The remote node reference count rose from four to five before
> this change and remained unchanged after it.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 

While the change looks correct, these details should ideally go below
the tearline. It is currently part of the commit message that goes in
to the tree.

Thanks and Regards,
Yemike Abhilash Chandra

> Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/media/platform/ti/vpe/vip.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
> index 4bac34eb8feacb5cd47c008a02e1625288285437..ae7d30fd6b178781e0651b422040d340d970b7dc 100644
> --- a/drivers/media/platform/ti/vpe/vip.c
> +++ b/drivers/media/platform/ti/vpe/vip.c
> @@ -3384,6 +3384,7 @@ static int vip_register_subdev_notify(struct vip_port *port,
>  		v4l2_async_nf_cleanup(notifier);
>  		return -EINVAL;
>  	}
> +	fwnode_handle_put(subdev);
>  
>  	notifier->ops = &vip_async_ops;
>  	ret = v4l2_async_nf_register(notifier);
> 
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d

