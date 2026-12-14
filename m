Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242689;
	b=VuqcT+IVyZ1iDwklJeafooJUKFWmL//DXAQIUKmMewune+SH5ub51vc6iRJqYqqOJN03
	 g0AvQBWgCQ1odH709dzrnTmJ7ZvSdrJ7Uwh0M9F9BAL8tHNWHB99CeZ2nmRL6pPBI98JK
	 khE1Lt7HGFP+GqbleQ+NvpigRUzinujTPq9H8/KjQiU/SGT7/sHNEy4tAS9Pdy6i70IJb
	 PdDmy10RKjNTtwxOksrLwBLxoMa8kOTpxIB5JUMvPgnGA4tqIp+VFpnbXkkLn4+WbuT06
	 zHeUUeITvOggUJi5S9BBjzCTDcwPdc/t76Diok4z0T66Wy3YSGqwQgI9yoaApxvP7DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242689;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qE9DIPr0DRHjHa49wuFqcVN2GGH4BkCcVzwrm1us2K8=;
	b=TSJOD/SnMEVOV2guOQCdIvhd/F1ceSmdER5XyeN/Raniwbr4mTD+VBi0//q93SJG41Ei
	 5Tv7z0M+yzPO5CEsynZbmQH37Rf8ATAwjzGlerOVtnpPb8bQs3r2Oz1E2EbgSe2m2LI3N
	 rp46jUo8V4As6He+M5TLVxT+/Jw/7PltAFq3eTRjUoPhBdZo6B8cohBo6ZNpNBKg/kQ4l
	 wq10iTPhvMjaku4bdJ2b44+VgTSdWoBCdVZVQydNwYTJw3wDlAXPXV2GAYJ2ZWlbiNB+3
	 roJ22UUJ+y4Yw6zgxo4vCoFmoWq3tRhaPc4DIubL+5ZlIo9GmozLWhkpa6UbklLl+Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=q3AadJEa;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=I1ZUEZ8a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234A9606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 10:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=q3AadJEa;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=I1ZUEZ8a
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UNXO3315908;
	Mon, 14 Dec 2026 05:04:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=qE9DIPr0DRHjHa49wuFqcVN2GGH4BkCcVzwrm1us2K8=; b=q3AadJE
	aAaUR1f6YxW7zVPEB3d0GLsj2MV3q/3467TdCPu9+YJWrsPqPGsfbvyFxzu2ZkBN
	CF9rNCmc6j1DWo0eu9tzZyv8z7O2uQa4lwRYwGAVoJNaKb5dRiV7QWd3wJGzaZ5T
	zv6Fns0d9BAfFTWUmz05W4zNH+zVfeZDCKfQ/dNy9eR8ly3aZZOnaHEIcMmZYh1d
	pe+eDEo2n2TAIJ0YfYo/x7/nlPxZd268NUZr7APCudjvpnzK23y4UUuToGgJYuCx
	BsYdwtLY0MDjBsA/N/Ja7M2vW1SCbITePfr38xtGqKnUdkCYQG83Dd5vGyTQsRzi
	4rbnLzh4cM5jZdw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=qE9DI
	Pr0DRHjHa49wuFqcVN2GGH4BkCcVzwrm1us2K8=; b=I1ZUEZ8ajDdpJWggo4jan
	eEJxDuoxJfVn08lGokSdEy7NB+NLoxlOPbMWeBE9zL4YHPpuLUq95Pap2U8wz6gi
	Irsp9+f3CUEwRd1LMBHhWgSwE4AzBu6pqMN90VnIzZHB8ukB3r3noX3COGqv9Uk5
	JKKHcE+oPblCLqUl1iewEJf4/pukKS6j4bbG052isBJ8A8KkP9NY9AOk94C4H27M
	53b0LD1gu5yODQFztQXEy5Ia7Z6kPRMI0vIDhvzttaK08aoaVTo0oVu9lxP5M/vf
	M+/beH2ChIwu+EE7C2Kox2vcdTnvt4PUOh8SPa1tfWmg7utSRrguJkRnQw5QgLra
	g==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013063.outbound.protection.outlook.com [40.107.201.63])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jhs6kkqxu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:04:44 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kfxBY1V7ay2pBNoYDBaOxrgUFvTfpJglceDo5cYDRohx1sO8Mf2zvhOg2TX4n3gu5g8/XPZG5A+Ct9/NKX6IxiaNUR8wPpsh7NtZCMySarBt9aHPOfN8r0hvGKADGEm4wfX4Y9DH5Rwv1n9IQJv0hox5BSIuWlirKTFN4DjQjfq44oe0TZC9q5AHppjoi79oKOWpDTxiO1X2qGMluRugqjmlcmN8+i0McCexIcphuoBVx2bz+z9hXICkkzhemkpZlGzJ9OE44ln2JI4GIgtBPSe/x1tXYtL238sS/eZcuN503hO1ictVEG5pzDiQlLg8u2Hv/vBbAorib3BBhELzfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qE9DIPr0DRHjHa49wuFqcVN2GGH4BkCcVzwrm1us2K8=;
 b=VVv3v68i5fjBXBkJ214xW2SoPWGgxt6z9EaY1yl5X7IleM1yWlywpA05Lr/vqJu4ZR37yT04Qjk20GCnvIqUD7s4rkH2T+IUa244jCYyh/SVMUR5MLWaBq47cg59N1pDQ8YHnI08yuXD6xh/fqlPuQxHG7Ywh5kgTa3t4euyEV1soW4tHPKxe+DJMOQd1CcJJh+D86mxqeNf+mAgvbU7dxytE+bq72pvx0i9479gsAX3TyixDBjEtcnC0lw3ofTQE97OUvUvMu28J14qicCeFE+3Q4smRoTb24ZgNbl3C7GydbEJvkwkJs+fq2TX+45oZyNHUwIz+T9HKXV2Ex3Iow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA0PR03MB5467.namprd03.prod.outlook.com (2603:10b6:806:be::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 10:04:41 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 10:04:41 +0000
Date: Mon, 14 Dec 2026 10:04:30 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: vunny.sodhi@intel.com, linux-media@vger.kernel.org,
        Cosmin Tanislav <demonsingur@gmail.com>,
        Dumitru Ceclan <dumitru.ceclan@analog.com>,
        sakari.ailus@linux.intel.com, chang.ching.yew@intel.com,
        kris.pan@intel.com
Subject: Re: [RESEND PATCH 1/2] media: i2c: max9296a: fix video pipe status register offset
Message-ID: <20261214100430.1153a42e699cbb36@analog.com>
In-Reply-To: <axb-oRlgoWn9_hVM@black.igk.intel.com>
References: <20261204033050.1188750-1-vunny.sodhi@intel.com>
 <20261204033050.1188750-2-vunny.sodhi@intel.com>
 <axb-oRlgoWn9_hVM@black.igk.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0099.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:50::22) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA0PR03MB5467:EE_
X-MS-Office365-Filtering-Correlation-Id: 40e9bf4d-8181-480a-3c47-08df59c9ab94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|10067099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|5023799004|11063799006|4143699003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	x2RMgHDFe9LL4LVkYhRtqmEWZ69NHNQYa5MSpP/yu4XTfoDxz+q8axpjoB3ouspRqXjo/jIIKLtEBGvkII4wpCpCxJX57rhYEH0rhrUcwUjDrvYh87rr3yGwoGJ6BdHfcIhh51NZN8jw6sfOYLTvRfxlLya6DX7k/ZQB7O5FWGgkS901VuR0oGEbWDxOgkaJCeBD+nXsbjd3CemSOl2VrIliV2ls6rNv3AooprpsMk+nYqOAi5FLoidTFn5JThXeJmTst9So3mVkMkHk2ihNXEAwaxtYzjGwXMUht4+S8wTcGvTCJ2hxXfdif7OCQFXD6iUoguOP20nDABz2ffKCgG2avczbbz0W5c0w0usTfFOAx+SzmrO1eshGaOj7FQg3ygQ7oGmVVYCe4bzQJ3FZH5iARz8zWtNgU2jOTir8/vuu6gHVuTui+m3kpDknj0SqCYE1MVhIov5iNOL2sLTAISjBJArmYxB7cWP65tzDNreXmjOA/nC2O/kXZMScRmWMg3ypyempVCFl1qfpXETVzXrwtWdyQD84rKVy8pNTdK4s1eiOyGmhXUHGW7+A45lqoQhdJhZSU3IriXl8UdKmBCP8D9qd7skjWXs6IBxXgBYw8V5ScmchXWcYjUFXAdfX
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(10067099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(5023799004)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S0ljV09MUURvYkhaYXdpQXZrZE5jQ1RuRWRMMzVkSmh3UklJUmRFQkZTbW5o?=
 =?utf-8?B?b1MwZUxsN1NTQ0grVjJJVGRseWNEY0RvVWxFNzlyY1hCUnRwT0JSWGFQY3U0?=
 =?utf-8?B?V1FyRmZFZ2wraHNJMUF5MWNwV0psVU5ZRVJBZTlrR0w5bW1VcUNpbEpNZlJM?=
 =?utf-8?B?R0I0alhYTHF6ME5IbWJrd2tVSm0zaUJkYWx6bE16TmpvbktCN3BvMkdCVU1i?=
 =?utf-8?B?M1JXb2Z4dmdwZnY3RGk5QW1SOFBLQk51a2NXTTBmTjhUQVJYUzNFY2ZNdHM4?=
 =?utf-8?B?cWVaUStiamp6cStIWWRFZUQrNFU1eDJJb3UwcHFhQzhVUlE1Z3JVK1lCdWhv?=
 =?utf-8?B?c3NqSU5BUUF0c3ZjMGFKVW9YbDhWbjhQbVFGVzhLL2Q5amt5NHVXRGg1Rjh1?=
 =?utf-8?B?dHlCcUphYy92UXh2eDFvYVorQUFLR0ZsVTdsVFFGdjl1UzZrbVBpZkJ1Ukdy?=
 =?utf-8?B?Y3VtU2NIalNmZkFzTXlPOW1aall3VDV0aUkvbnhWMkYveVFwOGlwZXBRN053?=
 =?utf-8?B?alVDOEdSNXdpcDRLZ2Y2c0dXZm9JYlFtUjhuTW8vTnYxYVAvWHkzYStmR0xO?=
 =?utf-8?B?UG91RFNMMGxhaXlIc0YwUndBZFh5T205M21Jbk1nQWJpUW0xK1hSMERxRWtq?=
 =?utf-8?B?UUcrYkZiVm9hZC9BT2VoY0JjK05LRnVQOW15dHNBb0hnOTloc05abklKL09Y?=
 =?utf-8?B?cmV2M1M4NE55ZGtEYXVRYkM3RGJiVEt4RzB1MTZScEN3RlVlVWpGaWEvK0Nn?=
 =?utf-8?B?dTU0NG4wSGtXaWlyZGJHcFE1Q3QwUUJhZjU2bDY3VXYxS3laQ1JTKzNQS2VR?=
 =?utf-8?B?ZEE5ZFNQaUUyU3pDVWxDWkFQMWJ0cFhMTENiRlN4NTBCUTBSZEZCUkFrNnA1?=
 =?utf-8?B?ZWJlS25sdEZQdXlaYUYweFh2SGRpNlhyREhFSEovYTJUK1ZKSFBDd09BTEVB?=
 =?utf-8?B?ZnpGT3FpczNOV2pTTVVJY3d1ZzRvUFJFaG5hRDAxWUVLKzJNcUo3S0REUW5h?=
 =?utf-8?B?THZJU3Y5T3g1ZzBjNTFJQVFtYVF3TVErUGhyN1duUEhUZFdDSFJ4ellsakQ5?=
 =?utf-8?B?bE4vTGlYRkFhWnhEcVJFSmV6SG1lQ3BXU0RBMStkdTF3NkJsRUg4ZDg5eUdk?=
 =?utf-8?B?K0IyWFBOMG1rcXRzcnV2cktlUmgzT2NqZ1hWZ3YrbmJqRFFaaUVXdnlMNi9F?=
 =?utf-8?B?WUxTK1BCMU4vcGdOdW9ydnpicWN4YWJyYXB4eDlJZngrRW1JYkNSVzNiTlFO?=
 =?utf-8?B?UktDaGcxKzVBVzk4Mm11K2I3eFZjbmxZdmJ5L0NkdFg5RnB1RTV2cmplVXg3?=
 =?utf-8?B?RzMxSlFrcHhvQ3Z4S1ZORENGTERYZGFpdmg1aG5EOXFkVUdIRnBpcjZ3VEpB?=
 =?utf-8?B?QXcySHl3bk1CekJwVGh1bWV3Z1FtcWgwaytpcFgveVlJK0g4VW4yT3FFaFZl?=
 =?utf-8?B?R3l5bmp0ajQyTHh3Yk55NlQ2bmpZdCtBcmc3ZkJQejhqVFRmYU8wU1pGMUQv?=
 =?utf-8?B?OUNxa0t2TGM5Y1JSNmZ4TzY2NEtoRTkrYi91bUd2RHpSTmd4MEZxN25YbEp2?=
 =?utf-8?B?ZXVzMHl1SjNHOTdITWdrNU13U0pZMzRyZUsxWHBlQ1RCVHEvUm5yOWoybWUy?=
 =?utf-8?B?eDZUSVV3ZlRDUWxvYVA2UmNzZHhMcE1ySndLWG5sR0FzZFd0eHFhRG5vajQw?=
 =?utf-8?B?LzZlTWNXYW13RHlvMndJOVRlWjN2SFJoZEljQWFqNzI3KzBRK2IyUzBBMktp?=
 =?utf-8?B?MVdha2E0YktWUGFHUXlURlpEVVVTdlArbldDZTlFeUt0a1lPcWVxSHBnSm9N?=
 =?utf-8?B?VnJ3L0tTM29CdW1LUzc1V2YwQXhCRnFqaGRQMzlrMmJySkZ2cE90eXhDNlh6?=
 =?utf-8?B?MmxTd3d5V1cwNXlYMktmTDJJVnFzOUNJTU9YWVlGS1FMaXBDckdzS3BUTmcy?=
 =?utf-8?B?WG9rM1NQNGVMaEdxNWpaUWtFNWkvVjBZcC9ieFFaWk8rTC9NWlFBMVVlMjRW?=
 =?utf-8?B?YXFEUkhNdkZqYmh0dGE3eXhVT0RNR1BVYkRIS2Uvam9iZURORGZ1bFc3ZHFO?=
 =?utf-8?B?NVZFMFF6czRYQmUzdjVxTDJBNW9Sam40Q2IzVzMrRkxXT0JJQnBGQVUxanE4?=
 =?utf-8?B?MnpKQUp6NlQ4Zm5YRmFtYmZPY1NOOWU5clVvcWQxUDNIR0NpUThhaDVBYnRM?=
 =?utf-8?B?SVhLdmd2YlZLbW5VNUo3dmg1b25aa1JiTzlpTjl4djYvc0xvcVJwSy9HVEdj?=
 =?utf-8?B?UDVvT21uVm5JRENqa0xoNDFtUXpjWHNwdnExQThWcnpxakRWcUtreUo5SkM3?=
 =?utf-8?B?NmpVTmlzMWJZd09iQksvRjRiRDB1akNzK0dzMWJYak9WelQwS1ZiQT09?=
X-Exchange-RoutingPolicyChecked:
	TeO7fk2EP0OmW8Rr6giGAY+hPBFv1NrCX1u2cGnUwCYAr576W2bMyty5eJWFnC1hMh27/GT6pWliuUPyUkhS/Gn/QdO2v9fssXuh+ZnhJifG7nuNj/fAz4hV2Fdl3UaMytppGxmJb0E9dCbSqELJ8dBl+3w9FvIXTxxUWk1BLMobfi2Kgd7jO8pYh+2q1Wx/AsFPBPytnosPlBwNoIs6Q8THrxeqCtvhSU8pDuNc76OjXcc1ZFEz1kjx5F3NtM9MuouJASa6NP1rS9vkJaEqFF0p9AKwkjpCnn54zSPsL4jKRm6e4rdHxysPj55VSzDVN0eSLSDjP6Hilq4TDiQ54A==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40e9bf4d-8181-480a-3c47-08df59c9ab94
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:04:41.3811
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QI9ImfejGpO964M42CICq0E91HQIQwEZcXPXFaFnOGzix8RGRFnhft/eKssbhqyA1v38WpgbvGPVjLhDRSI/Ew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR03MB5467
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfX8YavwoKJ3ISL
 FiJhYMcwpOnfwCFWWXxPSU9naagQyMgpiqJRrT9CHrMgye96Xs2rHPuGyucTVOuBi9f1DXL62LW
 cOfMAQsBNYvy6u7X8akY734Tq3BrVCG4jNkmdwomNOqHBzwfqLwR
X-Proofpoint-ORIG-GUID: Z2sEGUJwnBo9ANqBKE4Pzka4tJiMk_Hf
X-Authority-Analysis: v=2.4 cv=HeaB3SE8 c=1 sm=1 tr=0 ts=6b1fbf3c cx=c_pps
 a=42Ag0VRmng1YD8CjqzuPTQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=jsYFnIEWAAAA:8 a=gAnH3GRIAAAA:8 a=QyXUC8HyAAAA:8 a=_YhGh12UaRqA8_V31dEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=SLORCI2Ex52a7CAF1bCE:22
X-Proofpoint-GUID: Z2sEGUJwnBo9ANqBKE4Pzka4tJiMk_Hf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MCBTYWx0ZWRfXw5BlYQ1FpmbV
 L/+5+oDIn0BzwugjKLJHLuo8bRaskokXYfS5x8Gc9HKgfjXAEsLxe7HdCLQlBvr/FgqWjTSNfsO
 J5VfXwEGkPDAv75FdyWEScAEfN0xG8ZWBgVdSNT8YijsXwSsdXvJ3WY+bsy8JGRg+Jz8D9HQnoC
 /pFKp78g3Oqxxv5UFTZ/PODF9tIi9ye54jEhI8ehf1/GOPYJ50iG/yb7UzOvREAVT4aC2Zy0HDf
 KcKuVAVt/VyLll4e4U9L1bN/K8f4CQFvsaLjIjQRkY/HN+lDqEeOT4o5556oge0UK7+QNPJpDJ6
 MoRdzGpFJhtzHnwDyRRPNHCOTGLM6ZXMHdMpGpsfRFbJt5zSvSHGTnCLBrGW63XSGOcoD1j5Kov
 wGWTDNHgU9InF7Y+HzwivFUGKu5jwbgZ+ogCwrIoLRvh1C9Wj8Q93/pgugSd3rInlfnPoZ1/Fih
 9XfDzXIVJhnqTmi0dpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 spamscore=0
 malwarescore=0 phishscore=0 suspectscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140040

On Mon, 7 Dec 2026 19:44:49 +0100, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 11:30:49AM +0800, vunny.sodhi@intel.com wrote:
> > 
> > Correct the VPRBS base address used for pipe 0 status reads.
> > 
> > The MAX9296A datasheet specifies 0x1DC as the base address for pipe 0's
> > video pipe status registers. The register blocks are spaced 0x20 bytes
> > apart, so pipe 1's base address is 0x1FC. Using 0x1FC for pipe 0 reads
> > the wrong pipe.
>
> You need to refer to the document. Without that it's yours word against anybody
> else's. How can I be sure that you are correct? How the history of the Git will
> remember the grounds of this? Without a reference to the document and
> chapter/table/et cetera this one is harder to proceed.
>
> Nuno, is there a possibility to check with a datasheet or do you have it
> available without NDA?

Hmm this is odd! I don't find the datasheet in the public analog site
while for the other compatibles they seem to be public. The only one I
find is:

https://datasheet.lcsc.com/datasheet/pdf/02275ad672baf206e37e1fccbd8e4fbe.pdf?productCode=C2913271

which seems to corroborate the patch. But from a very brief look, things
do not look that simple. For example, max96714 [1] seems to npot even
define 0x1dc.

But maybe I'm just missing something. I'll just bring this into Dumitru
attention as he's much more capable than me to reason about these
devices.

[1]: https://www.analog.com/media/en/technical-documentation/data-sheets/max96714.pdf

- Nuno Sá

>
> -- 
> With Best Regards,
> Andy Shevchenko

