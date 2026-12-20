Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773590;
	b=QkvnrXG7WLlb/y9BH4wdoLViqx4AEI5BBd608qN+B4r4nCCWJiqUrYeLL8JP7iNXEjQZ
	 xQtBSGhlUgACMLGXP2sAhXaLOCHZZsK2L8DQr/FNXG2kLrP1NoIMamfcjnNL9qNsifxv5
	 G5aS9f2IhbNSa1w6BDY9PRPDKFj3406BuWXRgE3f5palRnimT4BzhKa24ySBgYEPqtj+Z
	 KPgtJ5xLgKjGAVea0mzki2lp7Ueq3rTpkdVh/QsUeDVBqB907EgXt/KEHUFaK/HO2BCoX
	 kO7u4IAkcq6h3/WGkt5/n0a7cXhVCbMO08s4BQnufp36XYd5He+AK8D0dT4hPm9RQNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773590;
	h=DMARC-Filter:Received:Received:Message-ID:Date:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7xPCcupp3w3EJv3WP04NRnaRu8zjWCGk6YsJBztLtmI=;
	b=GoGBu/HLvD5oA0oDeAKsDOruXEzGcAS4Lo0ZpOdGKKGK9guWdydtDxrK/1dkQJcICefC
	 kkM7Md6ZWtZYs4SCEZjIM0z4Fw237I90RYFAKvnQWQsNd1YDDkSn1uHQSBW2vlmthhscK
	 R4GShTIjdBNKFPxu4hD7Szny8J9akVgdCYmUcT9enQ6+EYTqAbzNUTSgtSr5WqxfnQz+V
	 xBU1PY5BZaYBJ7Y3CncekYdOUdvz3j5vKjJRLlrCQcyVc2h1ot4BWGk1hqkSAuolscjCT
	 lQ7YwCw+EpVVlQAb57ENO+vKKwhnMTYcpq70hTWzny7kli5yT9lvcZL/n3iHNBvTeBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stud.acs.upb.ro;
	spf=pass smtp.mailfrom=stud.acs.upb.ro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.127
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021127.outbound.protection.outlook.com [52.101.70.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8026C606A31A;
	Sun, 20 Dec 2026 13:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8026C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=stud.acs.upb.ro
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stud.acs.upb.ro
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vm1Xa9FpqmoF9xcehTcndzUKyB4iLHocdiG0avM2WgN3L9B+GshQM96RKGbsemYpjBiYRwX1VUXTJctffdstI3vAGYjyjCQfukgXnmp8W6+bbYSfHz8LlExJs724rZcu7W+auLTPw0vGpoo7SOB0QDldg2Wa5UxRKST2JPUTJvXE+1caCHtlsTQEvec0rABENJ0He+pI9KyJdXjVuuZhnXn+qChRAjN3hYY4kzIVexDODHlP8jA8i5W1+q2CJ2nEDw7Ybu+pvjBjzmQOXR9YS+KH+P4FXm/EoWxCwPVFxq08EaGemqG/iVk3t4OFwJgV9helz6nT9yM882NBsxDpwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xPCcupp3w3EJv3WP04NRnaRu8zjWCGk6YsJBztLtmI=;
 b=myuloOFddbY5kN9YLyMtIJuNFFvVi1xCW0yh8dPtdcMdbF6z5M1ZkK4zbvUlsPizR8Mz5DSWRlM2fDbC5YTL4HL9sl7LLby8YrOrddCBF62WKEk9nRwBo/i2cxNrPOSISlrtdxrNYUbx0LzioQ6zoZKaj4OqQ2HWvia24tAGrs3AQfJ/uait3O3xx36rZblpdgq1X7//dDYzh6nFkZPHoAw4BL3MHcTbFwPh5sMOOZvW8P+VXt3UNTAencfLGs8cXac3GysjGCtlhXgj7tNJhgq4jpI1ys+Oyr/GaUqC7/o49b6tL4dZhxGcZGyikUVwIhy95Y/rjVSuON+IsTX/1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=stud.acs.upb.ro; dmarc=pass action=none
 header.from=stud.acs.upb.ro; dkim=pass header.d=stud.acs.upb.ro; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=stud.acs.upb.ro;
Received: from PAWPR01MB11569.eurprd01.prod.exchangelabs.com
 (2603:10a6:102:512::11) by DUZPR01MB814076.eurprd01.prod.exchangelabs.com
 with HTTP via P2P; Sun, 20 Dec 2026 13:33:06 +0000
Received: from PAWPR01MB11569.eurprd01.prod.exchangelabs.com
 ([fe80::a74a:b63a:717c:6c3b]) by
 PAWPR01MB11569.eurprd01.prod.exchangelabs.com ([fe80::a74a:b63a:717c:6c3b%6])
 with mapi id 15.21.0731.011; Sun, 20 Dec 2026 13:33:05 +0000
Message-ID: <454a958b-b08b-4576-9ffb-1aa6ccd4eb59@stud.acs.upb.ro>
Date: Sun, 20 Dec 2026 14:33:03 +0100
User-Agent: Mozilla Thunderbird
From: Eric Andrei Sandu <eric_andrei.sandu@stud.acs.upb.ro>
Subject: Re: [PATCH v3 1/5] media: iris: support decode-order output on HFI
 gen2
To: Xilin Wu <sophon@radxa.com>
Cc: abhinav.kumar@linux.dev, bod@kernel.org, bryan.odonoghue@linaro.org,
 chris.obbard@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
 dmitry.baryshkov@oss.qualcomm.com, dragon@radxa.com, hverkuil@kernel.org,
 jason.pettit@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 loic.minier@oss.qualcomm.com, mchehab@kernel.org,
 nicolas.dufresne@collabora.com, sikrid@qti.qualcomm.com,
 vikash.garodia@oss.qualcomm.com
References: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
 <20261211-iris-va-fixes-v3-1-41b1b1b554d4@radxa.com>
Content-Language: en-US
In-Reply-To: <20261211-iris-va-fixes-v3-1-41b1b1b554d4@radxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0033.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:356::14) To PAWPR01MB11569.eurprd01.prod.exchangelabs.com
 (2603:10a6:102:512::11)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAWPR01MB11569:EE_|DUZPR01MB814076:EE_
X-MS-PublicTrafficType: Email
client-request-id: afbac7ae-192e-4477-8acd-17fbd1b641d3
request-id: e17722e6-2b5d-4580-f526-08df5e9dc73e
X-MS-Office365-Filtering-Correlation-Id: e17722e6-2b5d-4580-f526-08df5e9dc73e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|786006|23010399003|376014|7416014|6133799003|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	maiz0dqJ4H+gHjCvR7kowpEE3gcrX95y7JPrcJQSd1Wp6H6bYP7j3OCALpyCm64eSAlS67+HiWXhopkPJ9LSYnxVA7SfVxIhIh3VjvdaRC5tuLgJMzR71j93552RYNLzt44WMRse+qmKFVq2tmmVexxD+C56XUzXe4k5RkAARxWMfEqDWje+nbJI+76rHKkt2IAPVywGZVY80e9EciSTH/mR7L5BcZou3P3uToBnuwfbHFk+HK6B6ogBRVAYrTFucASOxf0Rz8OwjwKbaeXHHqyzTQqHHaaydsiNQo8cVJoh1JdrBQak04CUydHawjqwElrXvfZiQXTcXP2e/dOnJpSFRbUhiungcJye2P2iDF8da5fpz5w4IYVAAs6eZyOJ3JoAOOFIRouRT+nsF4km9Mwnum7nMVex0xfP4IaPuGFPYY+i7/6blem9GUqQtGne8wjGt+YFMzBAO3KMMbpEYaG4tnJYKBwOpTgzbSOyx1jgJmbUd9N2aStzZHHjkg2mvQgs8NWhIw6qKJ4fIAKdceuqpkEvHirbYk9zw3E+60mOONirx7x/74/Y9/s1BJnMDRPrV69aimYzgOvl30Cn+LEUxC8+tnzAjDANaa+SxZqidlL/3Re87/AxWhNYFYg7o2FFVTrcmoDohLpz4fMTEw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(786006)(23010399003)(376014)(7416014)(6133799003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0NCT0pFSTU3VXZrV1Bpc2V0VmVyaDY5d0I0SkJaSndKV1lPUUdwaWxmc0Y0?=
 =?utf-8?B?Y2thQXh3WDE3a3krdEd6WFIrckh1a2ZVZ3VXL0Zaalo4SDlaVWxDWnVxWkZH?=
 =?utf-8?B?OFIvNGxib2xFQlVtVDlIT3JlL2piOFAxazdxQWQyWVdLSm16VDI4QXJDNUZF?=
 =?utf-8?B?ZXdmbE5RWWZ4Vy9hRzE1cGxtZWdvMGF2WldsRXd0NDFwUU9PUk5MSTV5NC9R?=
 =?utf-8?B?SDllMmo4WGN4c3NVMThJSmtDVWMydk95KytDaXM2UTN4UDdlQUFXSGpjaVdu?=
 =?utf-8?B?VSs5SENETnRzWGZxMFQwYUpaVGNncGtIVUoyMXhndCtFNjNjOWJrdDJpVUlu?=
 =?utf-8?B?a3U4Zm9FYklvOU1aZ09CV2pjYjE5NFJ6T0k1WU9RZkpqbWdzaTJ0ZEoxN1Y0?=
 =?utf-8?B?TkVuSEdqanU1cng2SUZoU3ZaUVZEMW1WQkx3S0xlQkh6Vis1NlRrR3N4SmtY?=
 =?utf-8?B?MVpEb3hCVFJDdUVXaHRDNnhnaXdVNmxYdm5KV1Y0Mlp2dkc3OWpzODdKSVlj?=
 =?utf-8?B?QUpyakFDTDZKZGRsZ2Qrdk5uaTYyMXpNejJJS3BManVLUW5zQ2Z5NUVaM3Zx?=
 =?utf-8?B?ZURadHV6OUk0M3VFeXplTU5vSTZhd2FwSk41bzlCNjI1WXF5UVhaR2piVUZN?=
 =?utf-8?B?dS94NUhIQkxEVDV3S1V2ZTBNcWt4MVd3dFVTcVFhbVZHbkNqZjFVMSs3TlRj?=
 =?utf-8?B?cHk1NDd2Z2VBMWxTZmhxbmlLUFdGcDhmZ3ZteWd4WE9hU3ZvOS9YTGREK2x0?=
 =?utf-8?B?aDRIVm5ReXBpYkh2TGdBaXdIS2FKSXBMM0Q1d21HNzFRNmd4VUxXbGFFUjhE?=
 =?utf-8?B?VlJrbmhHR0h5c01BTHBnd1p0QzFGLy9HdnFTQkpRdHJKNkVyd0NGRUVadkZE?=
 =?utf-8?B?SnN6eS94c3ZWU1BpRHNPNENTcmlTUm5Xb2kvcHBRa1BRdENNa2o0MEQrRFlY?=
 =?utf-8?B?NU1EVDI3MEhEQWRkdlU5c2dKZkxMR082T3R6aDkyRjVBUTVoMnBNMnRJU2h3?=
 =?utf-8?B?S1I3c09QMXpWdzJrdHZLdWRzWStodXJRNHpRNVpXWW5xeVJvTytEMFovZ3Y3?=
 =?utf-8?B?RE4rWjhRTVp2UWUwU1JZa3phcENnTGhXelR6am4vc3V3N1d6dUNqbHRNcW9E?=
 =?utf-8?B?dVk1WG1QaHlEemwydDNEck4wT1FwTmNqRFdMVXVRUStMS0UyU0dsVmNvQ1Jw?=
 =?utf-8?B?K2lxbUo5dmp1eFA0eFF5Z1FYM0JiNGtmaDRKb3M2RnhPNDdhRGMzV2ZlRkdJ?=
 =?utf-8?B?N00xUytIMXVRM2FwWXB5dndNZVBFckNLNUx6MEFEZWdMT3BSVU5XczcxRmxz?=
 =?utf-8?B?Z3BkdnBXV2NHMG5EZTZTS1A0OUZIY09CVE4xQ25Cc0t1VmVwVXFRamM2WUl0?=
 =?utf-8?B?R1BmcFhaRlJzSGwvbTJndHFXeDF3RnJCYkduNm9uQzgxeHBLVXRSc0JsTGxi?=
 =?utf-8?B?aVVrNXVJOXVhUjBhSHdvZTB5QTlmYXpDYXp6VFpGY2djSGVtVS9TM3BVeWx6?=
 =?utf-8?B?VlYvZmNLRXpGbG1FSGdBelFGVGJpYWl4bkRBZXFrSmZVK2ZDS2JsaU1SMXY0?=
 =?utf-8?B?SE03VWN0QWJhc1V5eDVxY2J5RHpDbklSeE9SaHVSS213RHNHSmo1ZldQcENJ?=
 =?utf-8?B?VmxYRWt2eWJzN3pzcnp5MmFSRXFBTXo3VWpjUTEvWjJzWnFPRkpIbnNGcUY4?=
 =?utf-8?B?alpnNTlDblVBSnd2QklEOXBPYnVidDRKYUdkT0Y0TTl0eTZYMVZJL215T25u?=
 =?utf-8?B?N0syZlF2WExhV0JQZDNxRm1BSHpueEtHa3N4RzBVRkpGcjdJa0lwbkVvZ2Ev?=
 =?utf-8?B?dU8xR0NKUEZNdXFpK25UQzdJU2oreDJoRjg4UGxnQW9GaE1sZDVNWW9wcFRz?=
 =?utf-8?B?WWVCbzRacDlFR1JicUt4ek00UUVNODdicExzZVN6eUdSZ1g1UitmZ00wM0Jt?=
 =?utf-8?B?Mk1qdmdJY1h5S25leThMb2ZpL3VqWitpQmh3Nk52TVhoMFM0bm4vdTBGUVcw?=
 =?utf-8?B?S3RibVBTang0bmpOMjV4K0paY0Qzd0FTWFErUXJjRVBibGZRZVcyODVsZVJD?=
 =?utf-8?B?M1NOdFYrd3JzWWdsKzNhSlg0TjFaczlmMG15WkFJZjZxWjJlbVZDd05pOXZQ?=
 =?utf-8?B?d1B6b1k1NEltNDVreWdGMTlDZ0RTazJmZFlCVWx0K3ZkQmc1b2p0NXFzbkJL?=
 =?utf-8?B?cmlrZGV6eW5pRUMwTytPTjhqZUZwbDFTSWFaN09sSEk2SU1wa1JuSUJzeWdH?=
 =?utf-8?B?azF5eFR5OXMwL2JwT2RPdFRFd3hPeWN1a3NYU0w2QjEzQkNmZ2JuN1o2c2po?=
 =?utf-8?B?ZUx5RXlzWSt1VnZDaWlYSjZleEYwc212MnZ3Q2JDdlIxK25iQWM0bmVXMFRQ?=
 =?utf-8?Q?TFKGpNVOHpzskCWIyAZvGd3nMS7gnQff241F9?=
X-OriginatorOrg: stud.acs.upb.ro
X-MS-Exchange-CrossTenant-Network-Message-Id: e17722e6-2b5d-4580-f526-08df5e9dc73e
X-MS-Exchange-CrossTenant-AuthSource: PAWPR01MB11569.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 13:33:05.8008
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2d8cc8ba-8dda-4334-9e5c-fac2092e9bac
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: njhr/ZklfVN2kNLtdrcoD95vqCSZLdij80lRZimGq2wgmGTLUuWeUMbLD2gBLS//HYNi1GsM/lJePoqg6gGx5rZH2YuBd/byEk0ka20GYKL32pWn7wvcxSMXQ5sQhYTm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR01MB814076

On Fri, 11 Dec 2026, Xilin Wu wrote:
> Add both controls for HFI gen2 decoders.

Tested on a Steam Frame (SM8650, VPU 3.3, HFI gen2) on Valve's 7.2
kernel (72c2485b7cd2). The context in the cap tables differs there, so
I rebased the patch by hand; the logic is as posted. SM8650 uses the
same cap table as the SC8280XP you tested (platform_inst_cap_sm8550),
so this adds a second SoC and firmware, not another table.

Decoding through qcom-va-driver and ffmpeg -hwaccel vaapi, compared
frame by frame against software decode: H.264 (with B-frames), HEVC
and VP9, 150 frames each, all identical. The decoder exposes
display_delay and display_delay_enable.

Tested-by: Eric Sandu <eric_andrei.sandu@stud.acs.upb.ro> # Steam Frame, 
SM8650, decode only

I did not test 2/5, 3/5 (encoder) or 4/5 in a way I would put a tag on.

Tooling: the port of the patches to Valve's tree and the test scripts
were written with an LLM coding assistant. I reviewed the diffs and ran
the tests on the device.
