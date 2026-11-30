Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796010314;
	b=vtQoi+RUSIGBlsKPAusQxF9mcn/gJSu7XClu1Nvn5pvnOqBdP+Jo8Mk1b48jjUku1A8g
	 npnJwI4sCZxDFTURNESEpTMN+nr8QRmPX4rbk7opJWw3jEG57A7b7RP/c1X6R8VuIuMTH
	 oA5wGCYAYkYgQQ2R7ffvFHdA6gTPvEMLENvwSZpZozStzawADDicN6w0GW5pXsyinmQ7z
	 Lc9DYlOciEm42L8LanWtpFMVGhpIJ+cmQOaFvo5d9kCsjrAEQQpUOqlTR6hpv0BJ4Rl1+
	 aOxOPKaROa8Phob3h8ZWBaY+7gfl7vC4XhWwR1KvFvELYJKj2G2JXtBfxPoPs5zaMQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:CC:Subject:To:References:Content-Language:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cLGGGIYpGnCCJueY5+6BoI4tSWK6RXSMtPxMKbcbS9M=;
	b=thmSGqL8fP2TTcuwNrWEOtVFsei4WyQEdHYYc0Z4WecUECu7kyE16NzT6Z8pw1fz4RB4
	 fvZmKR6j13JUZko5wvSiTcjstGveFaT1Q/EojaRguH1C7T4vJAJwnti6nTOPQnIPBNuK3
	 QLKGi6d7ucO87AhUfOZOyokrHrl/tHU0oF2SovNA+qRxNpTynNg/q1bBqrWSsUTeU+Gn2
	 vkqpWXrRlimOeXUlewXWK2vvr/Ggc5KmHovoQAd8izLCmjkISTIFAtQLXrSlLYdUESZPS
	 IHft6hhdwFswnMMGLc/D4ZUMi3ZYWbbI+bS6eAz6KNppL3RWXZwK7ToN4ZDU0TN0kDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Gt3RQgG8;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mn+TwMKb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F5F606A329
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 03:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Gt3RQgG8;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mn+TwMKb
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0jLq0613449;
	Sun, 29 Nov 2026 21:45:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=cLGGGIYpGnCCJueY5+6BoI4tSWK6RXSMtPxMKbcbS
	9M=; b=Gt3RQgG889A4seloTPysei9F0gF//TF+LW+1JMFxh0RPwQq6L/w5h+/v6
	w1QbrMwpBfjAw2sdmjNd3P2E1UzoO9/gHvsaldU4e5hzgyIYZty7za2XLMUwxpkT
	sqDoDBTVM2jM4xmgo1jLoWeH6H5GC4EOlNnp3EsqYVLsnZV+ODvnPZGohARGVHDi
	wQ44OaGuxr86ercNhFzCIPgrNDV0JLN1YiSqj6+UlVb91/IDqRv4P8NZwtvptDMz
	wfijep16CmDfNycTNwD4C3PtmqKNr0mGGScKGM5WSIzMkyKhPuTnqYOCjmxZu1Jc
	9OEY50p1zu5UuN1Eatx4qR2bBp6LA==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011028.outbound.protection.outlook.com [52.101.62.28])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78bck7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 21:45:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AadrLLDJiQM6kjaZu9eKk3OMxvkLuteN9U6isZz45z3MVaidwxO8lEURn+Se7LXb77VNXJ+8VOYfQF+iFq2OUJQJF8igJlWk46/QLvYN5ONFsy1klcLVOB0IPSxHZBmNCjZ8I0+BPLanTjQkSnvQg8FW3VX8rrLkUlN/ZRJ+kA6HuLHU4qWbPJZwCldt9Np7xmd6WLX0bnfAecoAVYwCBXbmp69m1G8Aq8CPHmw3JX3XeO6jcrEHz0QwygoRPIqt4fzrnlJIrK/9+Wl7pUJa2/t6ecX60hpw9H9zwQjSXs/9zBlmbo03F9ItZkLQUSQtbwvPQtRCb/OBWlaf5harAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cLGGGIYpGnCCJueY5+6BoI4tSWK6RXSMtPxMKbcbS9M=;
 b=srDs3LiQhccPTGXROvuoyfRPkaZCDP/Ovy/hUa+vdMmX5XSDOSOpZxCwsyLQ99/dYW5QsmeNFGz5bYcC9yjIrDyvcMrjUZ9xmWOCnzsXDffZ6ASlLiy2ocjpICb9yvKZkGakvHvFnWtnCABVoUEEUkCwlNQ4shUpTPqCNulpYFLk71So2Gty2Z1hS7Q/ppBeqiSXVbm16+tLTR6KCoTMJSWfrJhGRKC/QvAn/OwwzgTXiKlXTbqH5I4TGhiWfYUn4+VKfqIrJUR6qjeoEPvg8dHSoDfx+9DtE2zZ0Lm2UyvxLYGUn833YfSptN89SFdtWc6oB7zuwd7qqKyEy3dNVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=linuxtv.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cLGGGIYpGnCCJueY5+6BoI4tSWK6RXSMtPxMKbcbS9M=;
 b=mn+TwMKbSLod79ByIukccJzylaOv83BfdV8yPPUdzG3T1NYo1B/B2tvrM26tBLZxR4V3ofUR92A6Gdz0WnfHzlmDISx0QsKvC/ToYH7x1yQEpDugc+xdkfbazGbf3dF07IckndKeJsyZdhLXVv64lJzRx394l/ir5Xk+gx6uQH4=
Received: from CH0PR13CA0038.namprd13.prod.outlook.com (2603:10b6:610:b2::13)
 by BLAPR10MB5172.namprd10.prod.outlook.com (2603:10b6:208:30f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 03:45:06 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:b2:cafe::ab) by CH0PR13CA0038.outlook.office365.com
 (2603:10b6:610:b2::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Mon, 30
 Nov 2026 03:45:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 03:45:04 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 21:44:29 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 21:44:29 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 29 Nov 2026 21:44:29 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU3iRDU280177;
	Sun, 29 Nov 2026 21:44:28 -0600
Message-ID: <45b24c81-58c8-4ab0-a0d7-f0187ba07da0@ti.com>
Date: Mon, 30 Nov 2026 09:14:26 +0530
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
CC: <s-vadapalli@ti.com>
Subject: Re: [0/3] media: Add V4L2_EVENT_BUF_PROGRESS and use it in
 j721e-csi2rx
To: <linux-media@vger.kernel.org>, Linux Media CI <media-ci@linuxtv.org>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
 <6b0c3585.ed0b4dca.1747f.1faa@mx.google.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <6b0c3585.ed0b4dca.1747f.1faa@mx.google.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|BLAPR10MB5172:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ced0f3a-077c-43ac-afc4-08df4e9451f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|4143699003|261009223027099003|18002099003|22082099003|13003099007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	okPeiie/IqWLtC2jkjdeeUkuKZkb19YjdDD2yYxrY9p2dI6t2UlI0VeOtZOMZr8JzJu9kV8HtYGzBUFqmBPHd8poP9dJhQMPtOxNEmttYkNvDB4ru6FbsX8cN1y60oC2+8bHzj6vb/dG7hu6Y9yBM0If1AarytAeZpTP2weCTlo6NIvYI+MmvPGmXtba6/2Vg0yTxLzjfDUuOfFYwS/lMhFRoXT1neG5BkzeqcJehYMg5wzzVq+olJHodWBLrcSyqcYXtnGUjHU5FiaJ7p7PcvN1ncDL7Wl10IPUymMtDhDT8f7jnNsignJRojYO4ucorprn6Mhyw8RIggWKlfAARgiy709+AEym6xixIXCMmmy5hV+4iAAocY0/ZqTetow7HMOd4CuA6c76T1eXUrPcE8gFQJN/Fr7ptEOewscZxjx2WBmuy4G797Wb1lI5tvBPelyL2WcLMUPkmgKSmOpGaHBE6zXuDVabvbsC8e3UvBz5+ZBuMv1dzuUH5OjYwGlavhmj45B+PmzlhB/VC8HM44+TGou9c8uAof1YXdzcbCICCt8Zn2hpxqJv9lYvGgAB1a/Rmf/LWcJX+rtgjNrbSkHnGwhsJyefqx+jcOVfVbCcpcebBl2tLWYc65JMP/I5GVZq3f8bOoRcYNGvQLP4JGIUAR3lVa15fl57asLvUTM=
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(4143699003)(261009223027099003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	d3tor2qngIoUGQTNF5WOcrBLH0HMeTrnP3f1+0Qg/avIg4zEnuaSFCgYpI740TXUsCveoD2pyX0OWqutISSrvFKXECIyl1XdYKGwpdihfMyFc7p3HRcMObh4CwVurZKPpLY0ulWbKfUDIR8Lp7miY3uW0x7mv5Wkfprrby1yoU2GcnaG5vYDPnVEmrDrHlkvh3RAIXpCfXWgfrwfVKYdj5NhSqp7kV1DzlvcJNeMgTeYwbC4zeZjaT4hbfoJ2qZPO9YzkRhbRTolxTEiTgXbi4wSCbT9R9gq2SnU5++UvR+rir3L4H7HT4lvTeGCne0LMIESDoLJb1sJ6aK9elZBo03U9UzVcSKFm8V5WQkZ5GEFhp7UDvcx8LHkchsRcM4hthlUa//XA+QEUOV+b5By4ioX47E4E+yGN4hvKO2OOXGOT1gHd5z3TTdZRdiKMHYC
X-Exchange-RoutingPolicyChecked:
	FD3if0ZzhmG8EQhpmg5K2mWQ1L8bLKftPzArVzjlFiVNP3d5TBLBRLYfYIF7r+qQNhPO84oN4D8Pf4rsBfwfLznTli+yJgj8DW9gxqxRcLqWJ/p+VO2oK8zDgw+m00IeUGqsfTX+UfdrdkBNj1xurq9975FltoHPL3dEfLhfNGLCzT70O+cr5yXKHa4p7wWdbOeP0yhOGLJjo+AWsMXgN9T5Utsh3QITamfVs76eEqfY3hPqJWPX1XXVaJJhVDBRZnjFyar79o2dt4Q4caj5KoIN8p3EqWKUAmPZhWXvsjBqysA6LpUwe6FIBU7BmN+hc7EOErC3fWrgv+82vNF/hQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:45:04.5730
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ced0f3a-077c-43ac-afc4-08df4e9451f0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5172
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNCBTYWx0ZWRfX6ESPNqZexYhp
 +bTmZtk0yefWlAQo/1XCM/7pE7C9Fk9EsWYsPDlvbPW+EksbyPO0fwgOCw0I8gEc3K3s+mR+piU
 XphfwpIcCMPMRW/AfE4eJyFsEHELkZg=
X-Proofpoint-GUID: X1G28UFZ_bfjPuzKKLHe9Tj47fR1x1o9
X-Proofpoint-ORIG-GUID: X1G28UFZ_bfjPuzKKLHe9Tj47fR1x1o9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNCBTYWx0ZWRfX2OS3vqmkVDml
 lGYp+zXyUOStCnZGhWww4/bNpYKnJYljKe68zAGmGKoqqWdJFyjvEoSdLwvmF5hvJFq3rl0g0W5
 HJH2zhAI396fE0L4baFxalRkOBEADC3vafnsV+9QG6ela8PdsVmoUuEtBwemLHeeAyU+eSSJWLC
 gaMP31CKOhrke9z0Bj3aj2ApE6RO8EbF1Eh20qGLc7W44rNtnnkY+s6DlrCdwrEn80HKLuQcZCp
 xEOBOEwnPC6eTw6UINOTI++BdSxDTm38McPuivBgtFs14k+CrD+d4H18TNlk108em5MGiwCotkv
 E8y5Xm31ZOSitwEpTYE7ny69xPwZn6KHCzvPjJwSo4rNIlK5kFK7EJxlmm/fgzdsDubcGXeX+jK
 gYMZ7ffwspuvWx3vLz6X8nIyL/mfoa7IaQ7mYhmnfS9AqGpurvMvQFx54geCLYhJXZrCphAw57Q
 sR4Gq85hU7h0HwvjshA==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0cf144 cx=c_pps
 a=1ZuumbNKwQvJCYYZUadJFg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=e5mUnYsNAAAA:8 a=VwQbUJbxAAAA:8
 a=l5mUot7QgF8XmfCkn-QA:9 a=QEXdDO2ut3YA:10 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300014

On 11/29/26 7:54 PM, Patchwork Integration wrote:
> Dear Siddharth Vadapalli:
> 
> Thanks for your patches! Unfortunately the Media CI robot detected some
> issues:
> 
> # Test checkpatch:./0002-media-v4l2-ctrls-Add-buffer-progress-controls-for-su.patch checkpatch
> CHECK: spaces preferred around that '+' (ctx:VxV)
> #82: FILE: include/uapi/linux/v4l2-controls.h:113:
> +#define V4L2_CID_BUF_PROGRESS_SIZE(V4L2_CID_BASE+44)
>                                                   ^
> 
> CHECK: spaces preferred around that '+' (ctx:VxV)
> #83: FILE: include/uapi/linux/v4l2-controls.h:114:
> +#define V4L2_CID_BUF_PROGRESS_INTERVAL(V4L2_CID_BASE+45)
>                                                       ^
> 
> CHECK: spaces preferred around that '+' (ctx:VxV)
> #87: FILE: include/uapi/linux/v4l2-controls.h:117:
> +#define V4L2_CID_LASTP1                         (V4L2_CID_BASE+46)

Although the above errors were caught in my local run of:
./scripts/checkpatch.pl --strict
as well, the file has no spaces between the '+' sign at other places as 
well. So it seemed to be a file convention to me and therefore I chose to 
retain this convention in my patches as well.

Regards,
Siddharth.

>                                                                 ^
> 
> total: 0 errors, 0 warnings, 3 checks, 47 lines checked
> 
> 
> 
> Please fix your series, and upload a new version. If you have a patchwork
> account, do not forget to mark the current series as Superseded.
> 
> For more details, check the full report at:
> https://linux-media.pages.freedesktop.org/-/users/patchwork/-/jobs/117593685/artifacts/report.htm .
> 
> 
> 
> Best regards, and Happy Hacking!
> Media CI robot on behalf of the linux-media community.
> 
> ---
> Check the latest rules for contributing your patches at:
> https://docs.kernel.org/driver-api/media/maintainer-entry-profile.html
> 
> If you believe that the CI is wrong, kindly open an issue at
> https://gitlab.freedesktop.org/linux-media/media-ci/-/issues or reply-all
> to this message.

