Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327990;
	b=GtRa8YtvHGTMM0rj6tPQfyI84MHdQViRsR0ohsA4pKRCiv5VkTVmS2i5Y9/y8JukjHGq
	 AjM9qJQVdAVc2ZnRrSor59Bj/N8yI6bs7MVKm4VICVP1MQzCJTeJq/PukmeZz+24Qc9Rq
	 m7oVNwa710q2Ks3GfW7Q67JgEQY3W2K4esvxfQ4YNGYadGC9cCYvbMnauvQg1cTmoNR6R
	 tHOZckwCbAGaggmsUQ33Kei2L0+62afI5sFLZv2DWTIn+AkdiPdxqzak2AGcwFLL6ee4N
	 VF1zzDcbOpSOQ03O6dD3ubG9vZjpX1NSjBnBzw9cKpBg4izEzKFlR7LcE0TjIglQMmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327990;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=LjBh6yZg/vZvmd/lyEdwhfACGClOoXVxdue86KEECNE=;
	b=lSr8PgarYdyAdl0T8xGe5h8A/m8ZaaTBYTb4RIiYNRXu2I5+Al/m2lh5EsAnO/WXtoeq
	 ciPAKvqjIDphpB9K5uyeIBm5L6Enh//d0fNff7MVFDvU3ylcXOwKx8y7eo3BDa/q2OqyL
	 wMh6JXqgN2BhSwW2cKFHNrFzMwq8zI2IPN61mHWw9ZKcIXSeH+LtG2nz9rx/3W5mtcBzz
	 sC+5koqDpsp8Xh+2YvYHKEn2alxt6PTRnPJKZ0GNqwi/9SHLqnStHYs4mkD1rWaxw29Ow
	 btj/HfKGPWDGbUgzgIVC3EPYKuC0ysIwexDNDpR1tRJ/TKykSJx4Fq+Ruf3Yfy33leA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XVAQGjHb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012041.outbound.protection.outlook.com [40.107.209.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07762606A32E;
	Tue, 15 Dec 2026 09:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07762606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XVAQGjHb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ltyA1FZSmhVD1e9xNUkjXBiQZ0Y7Ll1xA+ZICEb7MpzWDA3IAQ322f8mCDrwvtRoT3Qa3hsSnCuyibcLl0ghPpSXnHAeNRJULSxs2uNn2jBDjljYLKZqNrd62kesK3AzMjr2Av+MrMzcylVM/eDw/ohv5NkmLLmUQREEDSDpGtMmwKv0XQjNQ1u2/ZkQ4yGskQukl2JPwLJUxIusF4AJH8kUDA8MAqci9wioBGpQHpCrizTUYV7XpNgLF2o70XECquOCnoHIT5S2XargZ6h+I5Dg0dlMIk8XhB4IRybE+6PcnQxjq9rGCT5z0EuDnKlfH66xaHMvhsiYrzIF0vYipw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LjBh6yZg/vZvmd/lyEdwhfACGClOoXVxdue86KEECNE=;
 b=D3ZF6Wtq1xiclAxnEJP17r0720ouu1ElKtQy+8SW3LBFbvyVxOX8HSNVwqITDKZmNNb9VAP1AlVCjkWGUQn+b7u/HErG4IPnQo1Agza++Dp7B5e3DmmoBEfCUh58/ZwjFlGlew9eq2+mgnMGB8xQUQm92PqDjdjnLP8ZShR/K8B8NJyzPtpGjOfA9cFvygVPuj8k2+9qlUO4vgblniTlhnMrPup954FlQa77FAc7FTRDxHifv6hByWomwKImYn28ILhtuPRuf5GBfWxOWuSwMlKeDuVxaiWANWw3P9oPlSSnAHMEC5utT2P5BVQc7ZnP/L+njyxDMrUexQTxQYa9vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LjBh6yZg/vZvmd/lyEdwhfACGClOoXVxdue86KEECNE=;
 b=XVAQGjHbAQwu2XJ96A4z1WmGuTsPfXkpBOscq4WzQ5J9u8uWNmt1FqmYTRwEwdLSFKJaEafCcACuliJqgHQYsClW2LgLb5paDbWBVXEk/h6NtNxDIGr96IY9RUz5/ZfMxYICpjtHIjy50AYrOLCN2BvjYRY1Y//p5P5fLQWdLSc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by BL3PR12MB9049.namprd12.prod.outlook.com (2603:10b6:208:3b8::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 09:46:27 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 09:46:26 +0000
Message-ID: <c34914fe-3fdc-47d5-bc0a-10592da4d6c0@amd.com>
Date: Tue, 15 Dec 2026 10:46:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linux-media@vger.kernel.org>,
 "moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b"
 <linaro-mm-sig@lists.linaro.org>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0060.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|BL3PR12MB9049:EE_
X-MS-Office365-Filtering-Correlation-Id: 66aa1bcc-5221-4d9d-1517-08df5a904925
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|4143699003|11063799006|261009221227099003|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261102130727099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xVPdmJvPKf41ZDaXSc40YqFL1re+ur2FYqkbbLCjiOIndswuWrxVSyVDdOF5/0U8MfbIh9WROQsEvqyQtnzBrrfVLKlVDkkNN5/E+85RY8l2xE6vxeegY27+C0p/dw2LA0FJ0YIBdDGE+5Z+h5hkP7Cbjs0+ZQm88G7Gk3alhAz19HJU3t2MNsxDJ0Qbe7oAZmE4Vy4SOJWAFSRNrIY6zg6NnJVxDYuZY3GuY46BOFGvw4hLsq0vAy5lGCnXezOMiPoxKVlOoEtumX20NQdkSweHnXZq9i6185XJJOMFwXF/XwGKtDFq6LgjsDAkOsbmlua4m/pbOgkxWKOmDZ26R4SNZJlKqz51OsnShtoOeUd9G4OpclIyOxjI4N9vM3bFtIlzTjaOPqYgFYESKsSwFxxSNf7i9Y80VneoZabcacTxCLxMGOhJ1VUAkh5PJnpjYOtMpFC3uf6kdCowwJ7bsToy6fOMooBouXqgvWGgpKpFhS2N3b9ZWNIUFlPZoKF8CfiNhNhKF/5LFQHJSKHVu7b/p2lh6/nL5KydwWvJ9d+SY/LSHoe1aFCh2iMklBRcn2e3cWC7DSAnTDb8TkIekXedRmacZ2sEpXRvUMA9qz8Y388GPmQmbG6Uier5q5327ucgdjHsyXwm0DH52JV3kf/eDMjwjRbPszPSUFvA7WI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5685.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261102130727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SCtYWVhyczdiK1lNb3R4V1lpOStUK2hxSlg5SGcydWtUNzBpM2gxTVRlNCsw?=
 =?utf-8?B?Nm5OR1c4L1BSY0VsQlJqMDJYWXg0YjFLWXZyT2E5MXJwaXgrMnFJZys3dGJB?=
 =?utf-8?B?Ty85WHZTL0JrVHNaSURlcUtHS1ZONHVDaXQxK05XbW50a1prQi9vcmtKbzRI?=
 =?utf-8?B?N2NiRml5UVFYRTZIaDloak9VaEtvaUxwbENtbFY5enQ5L0lKcnpOM0kwL0xO?=
 =?utf-8?B?NlRuNXM1SGpGWE1Pb3llZzhsYTJSL0wxNmxMRmtmOE82UFJtUVJMZ0dDbm1X?=
 =?utf-8?B?bjBPeSsyTDZDcXBnTytoTGdENFJZdEpRMWZvWVlkdFlHU1YyRzJJNWZaaURS?=
 =?utf-8?B?SlQvTnZ4ZFdrcFlFRzZYNHB3SndjU2IxdmJCU01yNEZ2SjZFcEVHT0p2NmNp?=
 =?utf-8?B?Q0tZYmdObVk0NG51a2RHZTNPanBpb0NwZ3RvZExRQ1JJemVlYjIzZzdKeXB1?=
 =?utf-8?B?eUt6SEovMSt1YmpqTXF5a05UU0RVTFh5dGVrZWlSazY4QVJaR094cXFTQ1B4?=
 =?utf-8?B?RE5wSmYyU3lZMERJMUhqSUhTUTVLL1lEcXZhUEE0OHU3clI4eXlxS1FQRDQ1?=
 =?utf-8?B?QkdmZC93bUd3QWZaam5uczZDNkd1aWlWQ2NlekZUVXYwb2dUSlhyWXdaYm92?=
 =?utf-8?B?cnprc21CajhpZEVES3dFY3Iwa21jK3poUlV5VGVyTzdvTmpwZUZ3Z096ZGl3?=
 =?utf-8?B?WmV2ZXVLTERoeTQ1MmxubS94UkJ6MnhLZEVxTkJ0RTR3VFB6OHFPVVhBSldG?=
 =?utf-8?B?dG1JZ1krVWd4disrTnVjUkVsL2lKSFVmSzUxK292TWRWVzl1TkRWZStJbXds?=
 =?utf-8?B?RE4zWE1pclhqUFQ0RExXOUdsRDgzS2VNM0c3U3pMR3JnM1h6TVZ0SFNCN3dp?=
 =?utf-8?B?WXlSdE5sRUhvVThidklQYWpVeEZZZWlqNERBbGtPNzBoOWJiSWt2UG5hYkZI?=
 =?utf-8?B?dXA3ZkxWTWhidWI5dWtycG1Eb2s2cnpzTVdscC9GWlgwdktHc1F1VE05eHFi?=
 =?utf-8?B?OUk2VWNONVYwNzBZM1FON3FxeW1KdloyM2dCcTFOUUgrSVR2TkR3RENUaUY4?=
 =?utf-8?B?Ni8xY0ZwN0tGejdiT3JzcGFGanQ0UVlFY2ZKSlY0OUhrdVh6WGsrazdJSVBM?=
 =?utf-8?B?U1A3U3IyZkJLUDhIWWJ0ZnJsWUlYMU1abGtZN2RsekFKQ2I5b1JRdU1YbzFi?=
 =?utf-8?B?SS9pSjVlRGdYZ2l1dXdTbGFBM0VSWGxaR1djcm16blpObVRnVmlLdUx5eE1k?=
 =?utf-8?B?L0tCNFlDY2RMM25BRGo2RGYyTXpDQU5nTldJN2xyS1grV2t4MWRnUnhaY05h?=
 =?utf-8?B?bjcvblNLUGs3Q21ocFI1T0FISkQ1SVVwcldmNGV3QWJZRFlYWGlZREtkM2tl?=
 =?utf-8?B?N2x0SVdDN1hycHRJKzA0UlZmOU9PTnFodUFzUTMvbFdtS1daUHhSSC9vN3Ex?=
 =?utf-8?B?WnRmZlNsbUFqMEYxaU5LaW9mamVLR0g4Mm5JZG8yNjlNN2xSbDFudWtWbU5m?=
 =?utf-8?B?NDJrUllDOFlaakxTRWpReSt1MDhRRVlGSnAxdzNzSWRudTV6KzVOczAxRTda?=
 =?utf-8?B?eXE4OGIrWTlqOSt0T1Jsc2t1OU1Jckw0d1NESFZCNWVCeUU2L1BqSVZmNklB?=
 =?utf-8?B?TGZpKzhHQ2xrUW51QTNHTk9IUUo5UE9sUVd1aTU0bE5Vek1RbjRFLzdvMEVM?=
 =?utf-8?B?dzY1cVBWSGhBM05HZnBTMnFvenFOTkpvTFRzN21DSUlZc2Jmd0IycGtXU2g2?=
 =?utf-8?B?R2oyNlB4WFZIUzBtZVl1SldidTM3TWswdVN1bVZMam1CckpkdytOTFlFSmgw?=
 =?utf-8?B?OHU0Uk8wSEhOaDBPSzdRdi9FUFVnQ1RObFNEYUpXb1VKSDJwdkJDTCsrZFlN?=
 =?utf-8?B?bXpYcUtmVVN6aC8zRUpjNHhBdnV4ekdZWHhqcHBoZWk5SmJpM2tyVG1kQnlR?=
 =?utf-8?B?S3MzL3dCVXVaRUU0VVA0c2kxRGRUa2Vsbmo2NTZzeTVPdjV5aUlRZzA0MDBm?=
 =?utf-8?B?a1JGaktIZ0ZEOGNqUmc5NVRYa0VnaXhrdFJENWZTSEJvMllwUkJaK1k4ajRB?=
 =?utf-8?B?RENUMnJaU21DbHBPR1dMWnZmZUdZbVI1MEpwNnlraEl4UnptUHRxdENwS3hN?=
 =?utf-8?B?S0FqejJVcWJGRHNteStPTXZib1RoTmJYeVJ4N0huZUJYZHdldThBcHVzZjZk?=
 =?utf-8?B?TU9odmlVY3ZQVXZpTlQ2SWZaNFk2UVk4bG52NmlwQ3l3L3NPSyt4a3hRSzdO?=
 =?utf-8?B?cXJMaDhJa2RKSXk0UTFYaURRNE1FZU05Wnl0bFlrOVRIQWFvVzZxZXB6bWlY?=
 =?utf-8?Q?N3PSlpIIIibX7xQxmJ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66aa1bcc-5221-4d9d-1517-08df5a904925
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:46:26.2601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1sGhBw7S19GOwYcP3L/T2Axz3OMJ4KyYA54bhiRr3pe6mGj9Xoeef8l+EKrq2wbL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB9049



On 12/14/26 21:15, Rob Clark wrote:
> Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
> of the function is split out into a helper called under scoped_guard of
> the prime.lock to keep things tidy.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/drm_prime.c | 95 +++++++++++++++++--------------------
>  1 file changed, 44 insertions(+), 51 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index aee587c78ce2..2ef041129337 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_buf)
>  }
>  EXPORT_SYMBOL(drm_gem_dmabuf_release);
>  
> +static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_file *file_priv,

Please no dmabuf_ name prefix even if it is just a static function.

I'm also wondering why this gets its own function?

Regards,
Christian.

> +				   struct dma_buf *dma_buf, uint32_t *handle)
> +{
> +	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
> +
> +	WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
> +
> +	mutex_lock(&dev->object_name_lock);
> +	if (dev->driver->gem_prime_import)
> +		obj = dev->driver->gem_prime_import(dev, dma_buf);
> +	else
> +		obj = drm_gem_prime_import(dev, dma_buf);
> +	if (IS_ERR(obj)) {
> +		mutex_unlock(&dev->object_name_lock);
> +		return PTR_ERR(obj);
> +	}
> +
> +	if (obj->dma_buf) {
> +		WARN_ON(obj->dma_buf != dma_buf);
> +	} else {
> +		obj->dma_buf = dma_buf;
> +		get_dma_buf(dma_buf);
> +	}
> +
> +	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
> +	return drm_gem_handle_create_tail(file_priv, obj, handle);
> +}
> +
>  /**
>   * drm_gem_prime_fd_to_handle - PRIME import function for GEM drivers
>   * @dev: drm_device to import into
> @@ -293,68 +321,33 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
>  			       struct drm_file *file_priv, int prime_fd,
>  			       uint32_t *handle)
>  {
> -	struct dma_buf *dma_buf;
> -	struct drm_gem_object *obj;
>  	int ret;
>  
> -	dma_buf = dma_buf_get(prime_fd);
> +	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
>  	if (IS_ERR(dma_buf))
>  		return PTR_ERR(dma_buf);
>  
> -	mutex_lock(&file_priv->prime.lock);
> +	scoped_guard(mutex, &file_priv->prime.lock) {
> +		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
> +						  dma_buf, handle);
> +		if (ret == 0)
> +			return ret;
>  
> -	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
> -			dma_buf, handle);
> -	if (ret == 0)
> -		goto out_put;
> +		/* never seen this one, need to import */
> +		ret = dmabuf_to_handle_locked(dev, file_priv, dma_buf, handle);
> +		if (ret)
> +			return ret;
>  
> -	/* never seen this one, need to import */
> -	mutex_lock(&dev->object_name_lock);
> -	if (dev->driver->gem_prime_import)
> -		obj = dev->driver->gem_prime_import(dev, dma_buf);
> -	else
> -		obj = drm_gem_prime_import(dev, dma_buf);
> -	if (IS_ERR(obj)) {
> -		ret = PTR_ERR(obj);
> -		goto out_unlock;
> +		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
>  	}
>  
> -	if (obj->dma_buf) {
> -		WARN_ON(obj->dma_buf != dma_buf);
> -	} else {
> -		obj->dma_buf = dma_buf;
> -		get_dma_buf(dma_buf);
> +	if (ret) {
> +		/* hmm, if driver attached, we are relying on the free-object path
> +		 * to detach.. which seems ok..
> +		 */
> +		drm_gem_handle_delete(file_priv, *handle);
>  	}
>  
> -	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
> -	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
> -	drm_gem_object_put(obj);
> -	if (ret)
> -		goto out_put;
> -
> -	ret = drm_prime_add_buf_handle(&file_priv->prime,
> -			dma_buf, *handle);
> -	mutex_unlock(&file_priv->prime.lock);
> -	if (ret)
> -		goto fail;
> -
> -	dma_buf_put(dma_buf);
> -
> -	return 0;
> -
> -fail:
> -	/* hmm, if driver attached, we are relying on the free-object path
> -	 * to detach.. which seems ok..
> -	 */
> -	drm_gem_handle_delete(file_priv, *handle);
> -	dma_buf_put(dma_buf);
> -	return ret;
> -
> -out_unlock:
> -	mutex_unlock(&dev->object_name_lock);
> -out_put:
> -	mutex_unlock(&file_priv->prime.lock);
> -	dma_buf_put(dma_buf);
>  	return ret;
>  }
>  EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);

