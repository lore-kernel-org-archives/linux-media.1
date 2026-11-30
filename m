Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058654;
	b=2sCsTgqtHRCBnvfU9Uy9UXTlQl79mnYVXP+0c/YzxnL9jTqF/sjLJ8ryhdrCEkEETGLz
	 9BVl0b/PE55IlIzZ1yOpVhHFMyCxpj5Ru7sLN03snj0eueQUASq+CHs6a648BirF8olpi
	 FQpl0EMG4/57KFd3w5dPT7eLZkull3cqgDKIw/XemTI3YdSEpGM3DowYd28NjYkqVcimK
	 ZZJrN21UL9kb63ftUU4c2/okByWxONSRBxHfdRGrBBqY3jycCPLb4d8j1dAEdVi9LQAfH
	 PwFAiSl8HawhAOxUW7z7lOAqZ2xwyIyLvp7o6xh1Mvv/8ZRB9oOwVOi8KuKKyvgv2oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058654;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QYv0eowHTRnFBikknqDV5iuRmCfL3QUHVxAsl3Rv4Xw=;
	b=TO3HeR+deTKGMBxJNdmKRzjQRspQBVk9gZNVWuid3Ck/aeDhFVj6CRXpWKslFikL4x3a
	 VzeE4UNIX5hs/OXEYHQpbqoi0FLA+gYDck31er1IolCvkrCN+F2CqhOHoKfzf5xOWJtYo
	 KkCGn+ujW8wdmE+UmHHYWus37msort8mt1za2XHr8OSKpFU2CFTehmEQVDpDbDJrSJOUu
	 /iwPIJgqJWPSmmYug77KtynJnXPSJKcxpBJURHKrGaqqNs8KrsKkcnCEMCHC24bwrGAjU
	 5/M+bgR0V8cAYUc38y6btlVsG5OJAseueol5I4/ujLwzUXxamKs37fKU4drvIO8sJYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CgVQ9wIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.43
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013043.outbound.protection.outlook.com [52.101.83.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02E1606A31C;
	Mon, 30 Nov 2026 17:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02E1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CgVQ9wIC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SDmjT5iXIBntYttVl3fh6E+rI32yOa75XkLB2uMC8sqTx0/y5shouEtZU6BKl1TngPxBGageAcelgU1djA06Ov+7p4bJ0g+9qeEnNJugKKhvbbqdRb9buguqa5gmInAaWR8BhaCD8iFV4ixe/3a6GjoRBuwlNH65u4q5pg4TvNPNp7kqwrhVmLwmSI3RC+s2N2Re+bfTTRoeR/WtXy7mn6MbOGuJMB3NWbAFFW+MmxyXGxryQU/VUIzNgxmf/WV0XVgXFoo5XRUxKHOWZHg86k62B74qTjGrBaRiLl6zM4PGcS0tCgeogGPS3Xi05FtpImyHRK+7sYPAyM3v5Wj4kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QYv0eowHTRnFBikknqDV5iuRmCfL3QUHVxAsl3Rv4Xw=;
 b=r9pD2/LyhWnVwQ2iaEgXX+zliYkATpunNM9EyjHEE6NKaz2WVJq8WnO5TCib+ine1XPL6p1CTiYOt5wpKPiCdNwsbwQOAUqj2LWN3cOaFeYkvsvZTu3Eobni9uf4jObeIcAZEGTqtcVZ+J9VhHqGG2/2mKuvI77PhxptO+SEqxXUH735W3CEZV9SYd48hTiw/DGpJ5y7RnRfqy8HN5tYHhYNUJNnzgV+wbJTVMiMdJjodGuI00H8tmReqd5hF7jTNf998v2B1ezBPXCP6gAe/mQ/ZVb9NF8k7+XHBr9eH5zxiilH/16oDGHD1HA016HICqu1vJSuiVv3WYa3MpB8/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QYv0eowHTRnFBikknqDV5iuRmCfL3QUHVxAsl3Rv4Xw=;
 b=CgVQ9wICgPl7xNK76x7bUCvTl12e9MnM2aEJYHhXDi/BHy/J1Ze3onmMo+5UqVwc9d5zdaNQ5MNHvuvshyyeZqVRHM9uWjQo6H2MebbBjApZ/YIch6sGLez411aTLLVAucAbs7kJY9H69bGJ4NRPyiklnZAW43ZH1pu5m2amCev72dlAtTg7eXGTKmxtdtUzWUOQDF0rQ8C+rl7mJg9htqFFrzJrNFVPFiHGCTkvV1X6MBEqwqP+qOl4pSpUbx5XzDmjczA3gr68ixONQ/FftqlsjLXbHS+1vKYgShQBTOsk/EqM6+iKWzGmGKJdUfLG2d5O4LdIs3+Z63IuC60d0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10714.eurprd04.prod.outlook.com (2603:10a6:800:26d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:10:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:10:50 +0000
From: Frank.Li@oss.nxp.com
To: Ming Qian <ming.qian@nxp.com>,
	Zhou Peng <eagle.zhou@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiale Yao <yaojiale02@163.com>
Cc: Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 0/2] media: amphion: handle runtime resume failures
Date: Mon, 30 Nov 2026 12:10:42 -0500
Message-ID: <179605862915.1982525.8680619589346912319.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261019082754.1806443-1-yaojiale02@163.com>
References: <20261019082754.1806443-1-yaojiale02@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH8PR22CA0015.namprd22.prod.outlook.com
 (2603:10b6:510:2d1::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10714:EE_
X-MS-Office365-Filtering-Correlation-Id: db0cf1f9-d4ad-49bc-c109-08df4f04e219
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	TO05lwJ785r05Sq4p8Zb1WXvHxqejlrbeThTyN5nPIKCzqRpZLURnuq/05QWWjqGdbeZLJN/TFIXbVwUM5Pd9TXm+iJ2QdPsE9c19OCYHLh6dIPww3UGVpehc+xiMes1NEfKvhiikpISL5c6sK4xmxPZA/BDSVNON6Qe5+9fayQZKlm6XQuLr1YJwYgZHpx9VaJQ1nc9aUKoh+OGtWtOUzE0j73riMHwy5mlTxw/9Sgi1K9y0lpYvwSIRZD9AGy8PgxyhCIn0rA0kT3PIN/qsy3CA2Rhj0A8RgEkDabtkMSnKJYoLXp38ve1p6iV/vRr0Nnx4yY9CbSz3aHPGMuZdoy6wghBDjcD2lLdYuSxI+ItRS7dL51ex+RY8iW4ejTxKKcaY7uuewrx7Njzm4UvMyB+AcQp6Vnu/tW8hG2so/GNITc0O3myISwSWWIH8KWCvIaLwfAtyHrV0jylaU7gwYvWHAL2JP5csXv+5yt03KJysqRO1PxcpmuGoQQxwDJx3c4+gCjUQejUqwY6nRZ+0m3hkVXfZy2OHm3ptaYdCeTQfRzkK7MjCexJNEpaBpTIU+TLinbQ5biIg4/qFUeph78CO3e/Te+rPmylv7Ol++cc2WlNIQmdjhCnkrqktjYSFU6lMTFSqTkRuRe/EjJNH2jvtfrDwUzZdvpzL7HQdmM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUswSk51TFlFVVdLcUJHNWtVaTJneEZqVFlHcXcxWGZIUmFxVnVxL2VSKzJQ?=
 =?utf-8?B?ZS9LYXp6ZjA1VlNkNHB0SlZieTRCNGdkTzU1azFrRENyLzVhTUsxRWR5cHZS?=
 =?utf-8?B?N29KdldVSUJzWnNtQW1zMnFRUFllOG9tSVpmb3NzZDBjYlBWT2VmY2JXYmtZ?=
 =?utf-8?B?TGh1VGdHYjdaT2VSaHVKcCtyVmcwQStTTitQNEZFdTRuYXZIQ3NoZHIvb2lY?=
 =?utf-8?B?Y2JhU3NMOGJCSFRIQnA4RVI5K1NnaDBWVloyZldjbmwvekxPMEZPeEs1cy9U?=
 =?utf-8?B?Qkt6akUreWhjVUV0S3VnaWN1cHUxdzM4YWc0SDZad3ZjYkN6akdaQUVwckdz?=
 =?utf-8?B?R1VmUHppb1Y4VzVNbmEyRXpkeWs4OERnUDFnUmtvdStCaVdmOGVMREUvdVo1?=
 =?utf-8?B?NUxrdGNJVUphWXArV1JrdkJudCtwN05HNkZveXJYTUpDdFd5Yzh2NWs0cUxW?=
 =?utf-8?B?c21qTU9XYTE3azI4em5hcmRiazBySnBHai9iTnlYa3Z3MU1BM2tJcDRaR2VF?=
 =?utf-8?B?RWxUeDVlNzE1WHhxdWNJbnVreW9qblFwaS9EbTRrUi9rSlVRSGdIczBMcHVM?=
 =?utf-8?B?bkZqeThVNXMyRE9sMHVVTlRCR1J6SGRXZVBZK3BFbW56K0QyZE5qZ3RMM3hr?=
 =?utf-8?B?enYyZEZJVkhQTVFiQWpLMHByRG9sSnlNcjk1eVQ0ZmRwUUdMNjlCMTlaYmV1?=
 =?utf-8?B?QnFmNTQ0WTJBc1Jsb21IdUJPWnpOU2NzZUFITGt1d3V3clVOcHF5ZWY1ck1y?=
 =?utf-8?B?bWFOeHBkVWdLK21DTWNhbUpnQTZCRU1MTDBBRzQ1Yk9QMWkxem9Rdy9BNHk3?=
 =?utf-8?B?RGllczAyc0E5b3d4N0xqd0doa0pJaUNJWUs2M0QvaFlXcFdXQ040UmN4YUwz?=
 =?utf-8?B?dkdvYStMVkRlREdRTGhzSUFhbnlMaTZiSjhmNlhWdzRhenpHcTU0Zk9TVHRt?=
 =?utf-8?B?YTcxOWRuZmpoTXNIcjJUMWxVRUpYSmc4QXVoSkNZMllQTGxQOFlQRXdmNkV5?=
 =?utf-8?B?OVJLbG1mSnFaWDlJc0MyREpJUERqL1Jva29YRHUwTkZmYmFFam0xcFN0b1Nj?=
 =?utf-8?B?VUlkdGN5L0FSdlJvb25mZjhJbHNnam1tQkw4UUc1U0xKbTNRRzE2NW4zODQ2?=
 =?utf-8?B?c01EWWMvMDFULytud3IxQllSc0MwL3BjRFdaR1BsUnE5Z3Q4dFJRM0VFYTdu?=
 =?utf-8?B?eUQ1cDVwa2Y0MjRFSThaUDN3eEZEWEFWd3hzZjFSOHNBTDFYZmFGN3hWaHdw?=
 =?utf-8?B?eTBMOFZMM2ZRWUl4R3NmRVRYN09JWmdQTDJRdzJabitlUVB3M0xXTzhUU21v?=
 =?utf-8?B?d2orbkRaajZ6WjE2TmFNMEVvYS9xNW5QSmFsbStadWlNR3V3enhIUk55bzdW?=
 =?utf-8?B?VzFpaWhVdDRMUjFnY3RSalRCWFlwWWFRblNkSGJpcmtSME5PZUNXMW5PeDJW?=
 =?utf-8?B?MmdFSWUwWHVXUnNxa2cyamJoRGFJRHJpVEJUUnhVK00yYmxNNjg4V1JlTHd2?=
 =?utf-8?B?ZlFQdHlneVJTeDY4UW9reWhQb0NtWk93SE1RV0xKdldJOWtWQ3FvV29ocmRD?=
 =?utf-8?B?OFJrSVJtNzNsNEdYaUsydFNPaC9QM2tZNmJpNGlRQnV5NFRyZmZ5MXhKOHE2?=
 =?utf-8?B?YkY5NlczaS9PNVUxdDhKZU9PY29nNW8rQnZYUGJHWVZUYXFUQ3BySUZyTVh4?=
 =?utf-8?B?UGpHUy8yVnhqdmZQaGFUU1haT2Q3VDZ1enRBMkdKZnlwc3RiUHFyalJGeGpQ?=
 =?utf-8?B?cHU3UlRabE9tYzUrbXRQM05nU0Zwb1E4Ui85QURSY1NXdkFUTEJJV0VnR1My?=
 =?utf-8?B?bE9xWERKOTVJVFQwU0lFbTFZc1RReG0rQmoyN1pjZ2NMQ1FGOUxpY21iT2Jq?=
 =?utf-8?B?T2JkWUVieHR4ck1MbTJYa0VlNXA0QTF0blJZekdzbEJmN0hZclpDMjUzdUFE?=
 =?utf-8?B?WE1nTXlZcGZOVForbTNScnp5UGtYSkRmMVdLbzBTVm0xekNWQWJPSm0raHYx?=
 =?utf-8?B?ODJxS3F4NVZGeHVZTzlmNU8yR01VL25GWkJPZWY2aVFxSzVuZFY5V0tYMll5?=
 =?utf-8?B?anc5WjQ4K2lpLzY2ejBvdWxla3h2Q01ibVE4NzBnbm1jZWhkamphektaVDg1?=
 =?utf-8?B?Q0UvU0dBdStuSmxEMzZyVzdNYVZuSXFaZnFzd1c5MkpHVjdxdnJVWlUvWkhO?=
 =?utf-8?B?VDhWaERpVytCTmhoUEs4UGlzOCtIeWpTTGx1dFZ5SmU0eDdlWVJLb1V4WjdW?=
 =?utf-8?B?eWVIWGdZU1BMWGcrR01penQ3eWxhR2QxL05vQitDWHI0MmNkMzVsTUJoNHFX?=
 =?utf-8?B?akxkbks3N2pyWHA0V3FYQlNQTmVGOGJ5emQ0QlUyTTJ4YXQ2TXZqeEhMS24y?=
 =?utf-8?Q?50eDbJ9DJZYQzms+Rv5B3+D4AxyOz45s1b7mG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db0cf1f9-d4ad-49bc-c109-08df4f04e219
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:10:50.3153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UXnAU3BVtiRXR1e/7ZpApKe+FTBrRi0BaE+OvsCF65cG0zBht/mFHWEw0RAwSoWb3p2YYzLQZTonRsN3z7Oezf1AEkOstl75erWnIp2kdYnV/pTej12i/Tpa4WUoViRq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10714

From: Frank Li <Frank.Li@nxp.com>


On Mon, 19 Oct 2026 16:27:52 +0800, Jiale Yao wrote:
> The Amphion core request, resume, and debugfs write paths assume that
> pm_runtime_resume_and_get() always succeeds. If runtime resume fails,
> these paths access VPU state or hardware while the device is unavailable
> and later drop a runtime PM reference that was not acquired.
> 
> Check the resume result before taking the dependent path. The core patch
> unwinds its lock and avoids VPU access, while the debugfs write handler
> returns the error before accessing the core.
> 
> [...]

Applied, thanks!

[1/2] media: amphion: handle core runtime resume failures
      commit: 94eb68b8033b4ef630f9dd0a29c3ae9d05ef526b
[2/2] media: amphion: handle debug runtime resume failure
      commit: f1cd93d808eb60c11eb55a2d889e1848bf0db9b8

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
