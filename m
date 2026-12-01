Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.106
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117457;
	b=bRQ/Bee802sxCgnloTCq/RFiqE85QdFQXMCzv06iUZQBmgpsFV6cNA7WzfvB2u3bZR7G
	 m7YQ+eaN8RcEPPWtQl7WfYIEFPbcEpZ2KIQAaT0ANO8dYhdZLy/rxrkdYOv79ZYxLkG2k
	 UKcr3aKLS5mBEH1Ibdm09YfylAQo7PqKjPTDkyr3BEmzakLlXKcJWktV8MaXsdwp749Xq
	 Wdw9BUxFIle7wigY9bupi1DbFVJNmorfSCRb14lvoRekjw5TUkDRUk8aFKPOOsa4OOfCk
	 i2BI7ArPFxTWdeRlBHPTTllos2cOIJrNJYiZaOfEJx43zyf35Es0lFMulDmS7evUhlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117457;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=iCB4xEzIHSsOH5mU24soVqflx+aLw168zmWzx3tsiR0=;
	b=ENWJL8KTzeP0Qtv3gfLQ0Jn8bLqwem5rNoT9vMRnBBUSMMZBo4XQA64YNkGyMr6QgSym
	 8iZiA0bi1VwXAER5THUMxxhfu3fJ8dxk5Y9rbEE1rOkrmh5OGy8PT8r1PeECHbLzoVz9U
	 X6dlL9JPQGb6Fsggal6akxBYHFwJxf+kD8AWBvtp06XuNI5ZhAw2dUqUnkEngPbBexHpq
	 YzjOOGX1Z+sVYxhuHipgncmXw+ZOrlqXjL9Rjomn5j4LA4rKb5QvBpDoq0/x1Ji99anT9
	 t1GEcz18rEP/BAJsn4U8SGUgrgmbTO4aELMc4erGSdVYkI7A/HglNWoola+8wYtrChw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=dVwaBHkU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.106
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023106.outbound.protection.outlook.com [52.101.127.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DA6606A31A;
	Tue,  1 Dec 2026 09:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=dVwaBHkU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u1+pttcirGCG9zmIOBLJHqsw0Z8DvDG2Yh/u+t2+Aw+da4RJTG8p0Mv9rzNsPgnsSNtg+3MIJeRo2SJvBYtWefrxZDFYXQ6moFaZ6YXOAuZipkoYs9OrppmZQB7roIprYOz/gvFE7MqxejpYcKliTafpjouqI/fkaCEuEz3CRyqVj6UJX4zZnQ8E0Ti0ZpUhMyBYbT9U4NC+dcg1cWDpBwwkFW/QG+pWvXUN/4Uxk9fxjtpgjhq2q8v6joM921UkMcLglZ3cwBjF0ZvbRheDOi/2s4rDT0kWlGBqgrvis6yx3jHv8lBlS/POJm2DWUHCUXi586HqWWZwfP9jd8tajA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iCB4xEzIHSsOH5mU24soVqflx+aLw168zmWzx3tsiR0=;
 b=Fq/hT90oMsJRuygZDzwgeQULL7/V10i1LS+JiWnro3ctA915wpRTfsLFzJ0hcL1K6ISz3ko4o1dksVl5ijJoLMr6yyg3PQseJgqSEwBrtvKHzb2U2hm/dI/ly8cCjhOcqAC8AUwTQ8wkV3Q4wAQafq4d8F1xkW1gW4pmtOiFjUcyvfankERAYuLtKMIVdKyQoZURXkUV/vK1jqvh58hctObx2NN+oCR0P3xlSCXIHMOgJWRlAd+pGdP9Te0UZgSX1ZOqsN9+EHm/8v5E3mf+TidfmfuDbIfMAPcsH3M6CzsUjpcnI4mPEybgPPdiKoq6MSpnh8j2xMU9JZUAfWI1DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iCB4xEzIHSsOH5mU24soVqflx+aLw168zmWzx3tsiR0=;
 b=dVwaBHkUGzbi/DuGQ8SLMJQB3k+oRROngiU6OLJvWGR06AccLI6HCbqlyS4Zg54CqO714L0g+U+XFskI64EZ1w3I5RRBcNYHH220E6kWTF724ZIKt0RW3bGSGMgBwgwXesgIuUmci9PxsiBQbofod8rH7yRZ15YfbJUIF/rA2qTvGWiR9bWFz1D2+Yge3ycg4fi0sNXm/mHcbTrlDom/drcBi5oRkTihvGtmX3y5PdDPI+dVVNiqErCgHwwDq9xt/2s/SZOMHcmmhDnf+8l46eDNSp5B13HQS9+P51u+DkhHiMvy50/b0DKf+6hMAQOO2DG6BcCPd32Y3I7C42hZiQ==
Received: from TYZPR03MB5536.apcprd03.prod.outlook.com (2603:1096:400:5e::9)
 by SEZPR03MB7374.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 09:30:52 +0000
Received: from TYZPR03MB5536.apcprd03.prod.outlook.com
 ([fe80::2e34:b2c6:48f6:e7e0]) by TYZPR03MB5536.apcprd03.prod.outlook.com
 ([fe80::2e34:b2c6:48f6:e7e0%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:30:52 +0000
Message-ID: <13b35b91-b15f-43b8-bad3-d106fb23fc4b@amlogic.com>
Date: Tue, 1 Dec 2026 17:30:49 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 4/6] decoder: Add V4L2 stateless H.264 decoder driver
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261022-b4-s4-vdec-upstream-v12-0-616240978792@amlogic.com>
 <20261022-b4-s4-vdec-upstream-v12-4-616240978792@amlogic.com>
 <e46f242ea737c2adcd479646146da88a58733dc0.camel@collabora.com>
From: Zhentao Guo <zhentao.guo@amlogic.com>
In-Reply-To: <e46f242ea737c2adcd479646146da88a58733dc0.camel@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SL2P216CA0155.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:35::15) To TYZPR03MB5536.apcprd03.prod.outlook.com
 (2603:1096:400:5e::9)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB5536:EE_|SEZPR03MB7374:EE_
X-MS-PublicTrafficType: Email
client-request-id: 60d4b42f-4245-40bf-bae7-8d58f04edc7e
request-id: a389a2db-49bc-4ec1-341a-08df4f8dca6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|3023799007|261009223027099003|56012099006|10067099003|261022115727099003|261102123227099003|261026130827099003|261021133027099003|261021130227099003|261026135527099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261022113327099003|261022075727099003|261021123027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	4ywzc8dgXkMgUOno9ZaHvkIj6aqPzs7ThOeSGBcn0+oB7sGAimubeEW+YOtVrztIXXoHqdymo9b5Mr9S2pRuTHDRyOjYvWxha8iuwQmD8Rh39h52GXrVKsPXVfe4xb5Ufk+qpYtnaT7OOzI+4o4Q6/v1Al+ytt+IPzg1hsY5QqelH/YWvbaWm9lXti+icC4Qgep9QXjNv+GETOC+QUUbEeimgmeSF+SJiiCTLrtnFAqwzfZ8/Qoz/+eZ7/vrookLAmlpIU88QbJZsFlKwUJUnjKZt8pxIOcuXN0n907IPk0XWuySEhWXyy7McQP2smx4imfwigbxPQBpWq0Q746aP2WLkeORKIg51BRyCgYeKqYfl0wmzmr3N11r2ZLvT6sGLZj3u+xRQSKzdhWRwlwx0JIQkI5ODsYwvxS6ZanT4kTimkmM+kOzRQTVCC6+habAXauhlFWXC3nkJan5A91MVeCyGsOyJ8PoT/2BbLHQhpL0L5Kpj93AuiNFli36lPKdFODVx+HVSbnkhKgEY61BzgoxDkda4RmdMMWxt8gPi16de1/TH2j/Mv3qLi46CeEqW+8iz+i7RyIdCQRUqcOO4CmHVfF04A2mWvqwqmnCtr0L87fcL2GQjsjwLq+rhCFG9ELWYEtJSiBcNZhOkoaH/nSTSWRW2ZsgiMmacrBsxxI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(261009223027099003)(56012099006)(10067099003)(261022115727099003)(261102123227099003)(261026130827099003)(261021133027099003)(261021130227099003)(261026135527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022113327099003)(261022075727099003)(261021123027099003)(261021135927099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c1ZxMTF5MjA0K01HZXVoNVIrU3k0czEyRnhNdGhYSjR6RUNQVkVmQ2FNbFhl?=
 =?utf-8?B?dTNxN0hXWkVRSU5BMXVmNk1vNEVqaFRmMjFhVlRtbytybTI4YnZOT2EySCtS?=
 =?utf-8?B?U0RkNzFzY3EramdzdXFHdkkvNm1LOElBODYyTkdjWTI4aVA1Y2N3cTQzOUdy?=
 =?utf-8?B?c25TYVJLaVEvWkNiU1gvVTJhTFgxOWNNYzYzT1VEVFNVZFBPc05raXBKTFcy?=
 =?utf-8?B?d1dtMkF5R3NxRzZIV2lCYkczcloyZGVxR1YvdFgvUXF2V1BtV2hSU3dGZEN2?=
 =?utf-8?B?akFsdWNRV3IzM0FmUUNNSWE5UkRVclpweWpLcEsyYWI3RHJjYkV4cERoY0RQ?=
 =?utf-8?B?U3c4VkZDY2ZiWFRaeVVha202ZTRJdjIya3BSd3lDYjNES1l3RmNZdzJ4YlZK?=
 =?utf-8?B?ckJHZlJrUjZ0N0ZkemZXTGZRMzQ5OUpQNmE1WENnWTJ2R3FKaDRONkpDQW1u?=
 =?utf-8?B?ZUxkTkZXcUhINlB5VE5EL3pXNUdhWG42WFZRaE9obWIxUUxXamNjcDVac1Ry?=
 =?utf-8?B?WUYybHowSnVYYm90Uk1xc3NSeEtSTWxGVkV5bkI1Ui9pbTU4SEt6OWJ3TE9J?=
 =?utf-8?B?OExjV2phd2FMNHRUZXQ2dkw1V3g0REsrUVRTbGpQaU1pWXIwRHdQM1lvUHVX?=
 =?utf-8?B?VkIrOG9USDhncWh5cUtyc2pJM2xrVTRLV2dIVTd5Q3Q5L2FZYWY1OEI3TzZz?=
 =?utf-8?B?SDBiNjVFVGVZdnAxQ1lCN3VQNFNXYVJ4MXZ5NU9pRVM0YVc0WXRjSGJZWGov?=
 =?utf-8?B?Vk5aTkY5TldhRWpsSllmQnVteGJXU0ZXeCtFYndyVkprdzJlRCtOWGdxVTZy?=
 =?utf-8?B?TmNqdGZsa1hDSGlHeUtRQlZYQ0twSFRENlZTTWhhNThCbmxnOXl5eFZsL0RR?=
 =?utf-8?B?Y0pKaVBaR0Z4cHZFUFhpMGVkMnFUTjhOUkltdUdwdXhxOWRmWFVQUEpzR0RF?=
 =?utf-8?B?dktBQXJKVmw0TkFpK1NxUkc5blIyT01JRDZhcERBKzdLVmdBT1JxclZ1L0RT?=
 =?utf-8?B?WHpqZGIxSlhhSk9CZGRKek53RDFXRE9jWGp1MVp1YmNDTGllODBId0RVc1NG?=
 =?utf-8?B?NDVzSUdVQXNOUUszZFhFYytyenExYndab0t0R0duemFLY1F0cVd1TUhpenpG?=
 =?utf-8?B?TnpOTkYvS002QXJKdVVWL3BTbFBTckNwMDU3cTJDQ21BMzk0NWRieVRYTUhi?=
 =?utf-8?B?K3ZyS09TU3MrY3phNFNIZVE0NkFwS21ZdngyT1VaWWhWQjlHZk9Xa3hraUNE?=
 =?utf-8?B?TnYzbHpBR2dtQUQvQ3FGRXNETDVabS8vaTVQTW1BTm1zR2laZ0JSdTE0NTB5?=
 =?utf-8?B?cDdpVU1EVWYvNERLTFhBenh0QUsxM0F5Wk1HZmw1NVV3SHdObnA1OWxtZmFY?=
 =?utf-8?B?eEU4eW1TZGNyMDF2UEhOQmhON2IwQ2Z3R29yc1RSR1R0LzhpVVBHckRJTGI4?=
 =?utf-8?B?VXZOYnErcjdUalRGUnFsVlFYWldmSmk2TldSb0lVVkJFZFhBMFZ1ZDZGU0Z3?=
 =?utf-8?B?RnJ0cDkreXpVRjZscU5zKzA5TVZDRGtmUjgyaXlhd2huRWRKSTAvWjQxZlYy?=
 =?utf-8?B?d3VjaHp6bWJrdkZnUXFxdVZVTVlKRmNQZmdYSnVHUllNTGJaRTRmemxmQmhD?=
 =?utf-8?B?QzJYeTZkWTFmVGxVNHFyWHJ1SmNldnFaaVhjR2JNZ0lOaU5Va0hhVzQwMVZx?=
 =?utf-8?B?WVo3S1RWQlE0TmJ3WHVkWkQzVjhoSUZBQkhHWWR2My90NlRDSXI0YVR4Z3NL?=
 =?utf-8?B?ZEM4Nk9sREdQcHRmMHFtQVVMTkQrVmhtTDBoQjhibWhqcWYzMWI1RFoxWU9z?=
 =?utf-8?B?R1I5U1RRR003RDJHdStnRWVmM3hpZjllWEttRWZoUkgvNm9SNVUzcjl6QUJm?=
 =?utf-8?B?WnJOS3h4K3ZRand3bHJIRm85ajBKOGlWWVlFZlcyNjZVWFBYbm53d3FKcHJD?=
 =?utf-8?B?dTA5OTJTRmpGYVBqMllpSnliM1Jja0Jzc3BXb1lPUmp5RzB3MGoxWHZpb01W?=
 =?utf-8?B?b1VRQi9KVVdrSEZ4WVNYN0JaS0pTRitZRVBIeFhqQkMwMnRsQU1ZeG4yLzBi?=
 =?utf-8?B?N095NVNCWlg5RnhWdTFmekdEcGNWdnFiQ3pxM0xzN1VyTTNkZnU4aGt6Rmlv?=
 =?utf-8?B?ZUtFZFYzbnpNaXNmUW11YlN1SC9SMWZ2YitsODRLcVdqcGJzYm1PL0dGV0hx?=
 =?utf-8?B?SWU2b3ZId1VvamdndS9ZdzRzYjVYVW15emFieXhaNTlIL2cxWUVubTI2M1lH?=
 =?utf-8?B?NmQ0RFY0UFkyd1RTNTBYaEl3TUQybDBMSG5lYnZvMDZMcFBHTmM5R1l6WjVr?=
 =?utf-8?B?d3luaE9ncUJZYXMrcEtrcWtwMHI1alhadEFCL0JFdCtQR3ZnVXZsdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a389a2db-49bc-4ec1-341a-08df4f8dca6e
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB5536.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:30:51.9582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: houM1lBcfzvmIio9MHcO9ScLliazZNzgiI42cIPcaTjvRX2104O+XWgG0CUidptWPfeL9gW25wYdpM5mhz8lrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB7374

Hi Nicolas,
> Hi,
>
> second half, please break it down in 13, I won't review again this way.
OK, I'll break this into small patches in v13, I won't post it this way. 
Sorry for the inconvenience caused by this when reviewing.
> Le jeudi 22 octobre 2026 à 13:27 +0800, Zhentao Guo via B4 Relay a écrit :
>> From: Zhentao Guo <zhentao.guo@amlogic.com>
>>
>> Add initial support for V4L2 stateless video decoder
>> driver on Amlogic S4(S805X2) platform. In phase 1,
>> it supports 8bit H.264 bitstreams decoding. Currently
>> only progressive streams are supported.
>>
>> Signed-off-by: Zhentao Guo <zhentao.guo@amlogic.com>
>>
>> +static struct platform_driver aml_vcodec_dec_driver = {
>> +	.probe    = aml_vdec_drv_probe,
>> +	.remove   = aml_vdec_drv_remove,
>> +	.driver   = {
>> +		.name    = AML_VDEC_DRV_NAME,
>> +		.of_match_table = aml_vdec_match,
>> +	},
>> +};
>> +
>> +module_platform_driver(aml_vcodec_dec_driver);
>> +
>> +MODULE_DESCRIPTION("Amlogic V4L2 decoder driver");
>> +MODULE_LICENSE("GPL");
>> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_drv.h b/drivers/media/platform/amlogic/vdec/aml_vdec_drv.h
>> new file mode 100644
>> index 000000000000..23bf1a8ca4d6
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_drv.h
>> @@ -0,0 +1,168 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#ifndef _AML_VDEC_DRV_H_
>> +#define _AML_VDEC_DRV_H_
>> +
>> +#include <linux/platform_device.h>
>> +#include <linux/videodev2.h>
>> +#include <linux/clk.h>
>> +
>> +#include <media/v4l2-ctrls.h>
>> +#include <media/v4l2-device.h>
>> +#include <media/v4l2-ioctl.h>
>> +#include <media/v4l2-mem2mem.h>
>> +#include <media/videobuf2-core.h>
>> +#include <media/videobuf2-dma-contig.h>
>> +
>> +#define AML_VCODEC_MAX_PLANES 3
>> +#define AML_VDEC_MIN_W    64U
>> +#define AML_VDEC_MIN_H    64U
>> +#define AML_VDEC_1080P_MAX_H  1088U
>> +#define AML_VDEC_1080P_MAX_W  1920U
>> +
>> +struct aml_vdec_ctx;
>> +/**
>> + * enum aml_fmt_type - Type of format type
> Doc missing, see CI report, applies in many places.
OK, I'll check everywhere and add them.
>
>> + */
>> +enum aml_fmt_type {
>> +	AML_FMT_DEC = 0,
>> +	AML_FMT_FRAME = 1,
>> +};
>> +
>> +/**
>> + * enum aml_codec_type - Type of codec format
>> + */
>> +enum aml_codec_type {
>> +	CODEC_TYPE_H264 = 0,
>> +	CODEC_TYPE_FRAME,
>> +};
>> +
>> +/**
>> + * enum aml_queue_type - Type of queue : cap or output
>> + */
>> +enum aml_queue_type {
>> +	AML_FMT_SRC = 0,
>> +	AML_FMT_DST = 1,
>> +};
>> +
>> +/**
>> + * struct aml_video_fmt - aml video decoder fmt information
>> + * @fourcc: FourCC code of the format. See V4L2_PIX_FMT_*.
>> + * @align: Describe the align width/height required by hardware.
>> + * @is_10_bit_support: If the curr platform support p010 output.
>> + * @type: Curr queue type: capture or output.
>> + * @codec_type: Codec mode related. See aml_codec_type.
>> + * @num_planes: Num planes of the format.
>> + * @name: Name of the format.
>> + * @stepwise: Supported range of frame sizes (only for bitstream formats).
>> + */
>> +struct aml_video_fmt {
>> +	u32 fourcc;
>> +	int align;
>> +	int is_10_bit_support;
>> +	enum aml_fmt_type type;
>> +	enum aml_codec_type codec_type;
>> +	u32 num_planes;
>> +	const u8 *name;
>> +	struct v4l2_frmsize_stepwise stepwise;
>> +};
>> +
>> +/**
>> + * struct aml_vdec_dev - driver data
>> + * @plat_dev: Platform device for the current driver.
>> + * @v4l2_dev: V4L2 device to register video devices for.
>> + * @m2m_dev_dec: Mem2mem device associated to this device.
>> + * @vfd: Video_device associated to this device.
>> + * @mdev: Media_device associated to this device.
>> + * @dec_hw: Decoder hardware resources. See struct aml_vdec_hw.
>> + * @pvdec_data: Decoder platform data. See struct aml_dev_platform_data.
>> + * @dev_mutex: video_device lock.
> Locking needs more doc, I can't review your locking if I don't know what is the
> purpose.
OK, I will add detailed documentation explaining.
>
>> + */
>> +struct aml_vdec_dev {
>> +	struct platform_device *plat_dev;
>> +	struct v4l2_device v4l2_dev;
>> +	struct v4l2_m2m_dev *m2m_dev_dec;
>> +	struct video_device *vfd;
>> +	struct media_device mdev;
>> +
>> +	struct aml_vdec_hw *dec_hw;
>> +	const struct aml_dev_platform_data *pvdec_data;
>> +
>> +	struct mutex dev_mutex;
>> +};
>> +
>> +/**
>> + * struct dec_pic_info - pic information description
>> + * @cap_pix_fmt: Pixel format for capture queue.
>> + * @output_pix_fmt: Pixel format for output queue.
>> + * @coded_width: Width for decode.
>> + * @coded_height: Height for decode.
>> + * @fb_size: Frame buffer size for Y or UV.
>> + * @plane_num: Num for planes for curr format.
>> + */
>> +struct dec_pic_info {
>> +	u32 cap_pix_fmt;
>> +	u32 output_pix_fmt;
>> +	u32 coded_width;
>> +	u32 coded_height;
>> +	u32 fb_size[2];
>> +};
> Inconsistent namespace again, and a bit of an overlap with fmt struct, can you
> explain int he doc blob.
Indeed I'm already working on the v13 patches, and the struct 
dec_pic_info is already dropped, so it will not exist in the next version.
>
>> +
>> +/**
>> + * struct aml_vdec_ctx - driver instance context
>> + * @dev: pointer to the aml_vdec_dev of the device.
>> + * @fh: struct v4l2 fh.
>> + * @m2m_ctx: pointer to v4l2_m2m_ctx context.
>> + * @ctrl_handler: V4L2 ctrl handler.
>> + * @v4l2_intf_lock: Mutex lock for v4l2 interface.
> Not clear what you protect from the doc.
It's for the both vb2 queues, I'll clarify it in the doc.
>> + * @codec_ops: Codec operation functions. See struct aml_codec_ops.
>> + * @int_cond: Variable used by the waitqueue.
>> + * @queue: Waitqueue to wait for the current decode context finish.
>> + * @pix_fmt: To store the V4L2 pixel format.
>> + * @dec_fmt: To describe the decoding format supported by hardware platform.
>> + * @is_cap_streamon: indicates if the current capture stream is on.
>> + * @is_output_streamon: indicates if the current output stream is on.
>> + * @dos_clk_en: indicates if dos clk is enabled.
>> + * @pic_info: Pic information for curr decoder context. See struct dec_pic_info.
>> + * @curr_dec_type: Current decoder type. (CODEC_TYPE_H264, etc.)
>> + * @codec_priv: Pointer to current decoder instance.
>> + */
>> +struct aml_vdec_ctx {
>> +	struct aml_vdec_dev *dev;
>> +	struct v4l2_fh fh;
>> +	struct v4l2_m2m_ctx *m2m_ctx;
>> +	struct v4l2_ctrl_handler ctrl_handler;
>> +	struct mutex v4l2_intf_lock;
>> +
>> +	const struct aml_codec_ops *codec_ops;
>> +	int int_cond;
>> +	wait_queue_head_t queue;
>> +	struct v4l2_pix_format_mplane pix_fmt[2];
>> +	struct aml_video_fmt dec_fmt[2];
>> +
>> +	bool is_cap_streamon;
>> +	bool is_output_streamon;
>> +	bool dos_clk_en;
>> +	bool curr_frm_err_flag;
>> +
>> +	struct dec_pic_info pic_info;
>> +	u32 curr_dec_type;
>> +	void *codec_priv;
>> +};
>> +
>> +static inline struct aml_vdec_ctx *fh_to_dec_ctx(struct file *file)
>> +{
>> +	struct v4l2_fh *file_fh = file_to_v4l2_fh(file);
>> +
>> +	return container_of(file_fh, struct aml_vdec_ctx, fh);
>> +}
>> +
>> +static inline struct aml_vdec_ctx *ctrl_to_dec_ctx(struct v4l2_ctrl_handler *ctrl)
>> +{
>> +	return container_of(ctrl, struct aml_vdec_ctx, ctrl_handler);
>> +}
>> +
>> +#endif
>> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_hw.c b/drivers/media/platform/amlogic/vdec/aml_vdec_hw.c
>> new file mode 100644
>> index 000000000000..043f0bbf3251
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_hw.c
>> @@ -0,0 +1,570 @@
>> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#include <linux/interrupt.h>
>> +#include <linux/irq.h>
>> +#include <linux/of.h>
>> +#include <linux/of_device.h>
>> +#include <linux/of_platform.h>
>> +#include <linux/of_address.h>
>> +#include <linux/slab.h>
>> +#include <linux/firmware.h>
>> +#include <linux/iopoll.h>
>> +
>> +#include "aml_vdec_drv.h"
>> +#include "aml_vdec_hw.h"
>> +#include "aml_vdec_platform.h"
>> +#include "aml_vdec_tee_fw.h"
>> +
>> +#define MHz     (1000000)
>> +#define MC_SIZE (4096 * 16)
>> +
>> +static struct pm_pd_s vdec_domain_data[] = {
>> +	[VDEC] = {.name = "vdec", },
>> +	[HVDEC] = {.name = "hvdec", },
>> +};
>> +
>> +u32 read_dos_reg(struct aml_vdec_hw *hw, u32 addr)
>> +{
>> +	u32 ret_val;
>> +
>> +	regmap_read(hw->map[DOS_BUS], addr, &ret_val);
>> +
>> +	return ret_val;
>> +}
>> +
>> +static void dos_reg_write_bits(struct aml_vdec_hw *hw, u32 reg, u32 val, int start, int len)
>> +{
>> +	u32 mask = (((1L << (len)) - 1) << (start));
>> +
>> +	regmap_update_bits(hw->map[DOS_BUS], reg, mask, val);
>> +}
>> +
>> +void dos_enable(struct aml_vdec_hw *hw)
>> +{
>> +	dos_reg_write_bits(hw, DOS_GCLK_EN0, 0x3ff, 0, 10);
>> +
>> +	regmap_write(hw->map[DOS_BUS], GCLK_EN, 0x3ff);
>> +
>> +	regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 31), 0);
>> +}
>> +
>> +void aml_vdec_reset_core(struct aml_vdec_hw *hw)
>> +{
>> +	unsigned int mask = 0;
>> +
>> +	mask = (1 << 21);
>> +
>> +	regmap_update_bits(hw->map[DMC_BUS], 0x0, mask, 0);
>> +	usleep_range(60, 70);
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0,
>> +		     (1 << 3) | (1 << 4) | (1 << 5) | (1 << 7) |
>> +		     (1 << 8) | (1 << 9));
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
>> +	regmap_update_bits(hw->map[DOS_BUS], VDEC_ASSIST_MMC_CTRL1, 1 << 3, 0);
>> +	regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_MUX_CTRL, 1 << 31, 0);
>> +	regmap_write(hw->map[DOS_BUS], MDEC_EXTIF_CFG1, 0);
>> +
>> +	regmap_update_bits(hw->map[DMC_BUS], 0x0, mask, mask);
>> +}
>> +
>> +void aml_start_vdec_hw(struct aml_vdec_hw *hw)
>> +{
>> +	u32 reg_read_val;
>> +
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
>> +
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, (1 << 12) | (1 << 11));
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
>> +
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_read_val);
>> +
>> +	regmap_write(hw->map[DOS_BUS], MPSR, 0x0001);
>> +}
>> +
>> +void aml_stop_vdec_hw(struct aml_vdec_hw *hw)
>> +{
>> +	u32 reg_val = 0;
>> +	int ret;
>> +
>> +	regmap_write(hw->map[DOS_BUS], MPSR, 0);
>> +	regmap_write(hw->map[DOS_BUS], CPSR, 0);
>> +
>> +	ret = read_poll_timeout(read_dos_reg, reg_val,
>> +				!(reg_val & 0x8000),
>> +				10, 100000, true,
>> +				hw, IMEM_DMA_CTRL);
>> +
>> +	ret = read_poll_timeout(read_dos_reg, reg_val,
>> +				!(reg_val & 0x8000),
>> +				10, 100000, true,
>> +				hw, LMEM_DMA_CTRL);
>> +
>> +	ret = read_poll_timeout(read_dos_reg, reg_val,
>> +				!(reg_val & 0xfff),
>> +				10, 300000, true,
>> +				hw, WRRSP_LMEM);
> Make a loop and break on success?
OK, I'll rework this.
>
>> +	if (ret)
>> +		dev_err(hw->dev, "%s, ctrl %x, rsp %x, pc %x status %x,%x\n",
>> +			__func__, read_dos_reg(hw, LMEM_DMA_CTRL),
>> +			read_dos_reg(hw, WRRSP_LMEM), read_dos_reg(hw, MPC_E),
>> +			read_dos_reg(hw, AV_SCRATCH_J), read_dos_reg(hw, AV_SCRATCH_9));
>> +
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
> Looks like you sent tree time the same, why?
>
>> +
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, (1 << 12) | (1 << 11));
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
>> +
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
>> +	regmap_read(hw->map[DOS_BUS], DOS_SW_RESET0, &reg_val);
> same.
This is a hardware requirement on the older platforms, the repeated 
reads/writes are needed to ensure the hardware state settles. The new S4 
platform should no longer have this issue, but since this driver is 
expected to support older SoCs such as SM1 later on, I think it woule be 
better to keep this.
>
>> +}
>> +
>> +void aml_vdec_set_curr_ctx(struct aml_vdec_hw *hw, void *ctx)
>> +{
>> +	mutex_lock(&hw->ctx_mutex);
>> +	hw->curr_ctx = ctx;
>> +	/* the frame context takes over the initialization claim */
>> +	if (ctx)
>> +		hw->init_ctx = NULL;
>> +	mutex_unlock(&hw->ctx_mutex);
> Why?
You mean the hw->init_ctx? I have dropped init_ctx and redesigned the 
lifetime hw->curr_ctx. As mentioned in my previous reply, there was a 
defect where the hardware had already been started by the current 
instance, but it could be powered off again during another instance's 
exit. This will protect against the case mentioned above.
>> +}
>> +
>> +static int vdec_clock_gate_init(struct aml_vdec_hw *hw)
>> +{
>> +	hw->gates[CLK_DOS].id = "dos";
>> +	hw->gates[CLK_VDEC].id = "vdec";
>> +	hw->gates[CLK_HVDEC].id = "hvdec";
> Can this be some sort of platform data instead?
Yes, it should be more suitable to stay in the platform data.
>
>> +
>> +	return devm_clk_bulk_get(hw->dev, CLK_MAX, hw->gates);
>> +}
>> +
>> +static struct clk_bulk_data *vdec_get_clk_by_name(struct aml_vdec_hw *hw,
>> +						  const char *name)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < CLK_MAX; i++) {
>> +		if (!strcmp(name, hw->gates[i].id)) {
>> +			if (hw->gates[i].clk)
>> +				return &hw->gates[i];
>> +		}
> Please chech, but devm_clk_bulk_get() does not change the array order, you
> should be able to pick by index.
OK, I'll rework this, get the clock items by index instead of a loop check.
>
>> +	}
>> +	return NULL;
>> +}
>> +
>> +static void pm_vdec_power_domain_release(struct aml_vdec_hw *hw)
>> +{
>> +	int i;
>> +	const struct power_manager_s *pm = hw->pm;
>> +	struct pm_pd_s *pd = pm->pd_data;
>> +
>> +	for (i = 0; i < VDEC_MAX; i++) {
>> +		if (!IS_ERR_OR_NULL(pd[i].link)) {
>> +			device_link_del(pd[i].link);
>> +			pd[i].link = NULL;
>> +		}
>> +
>> +		if (!IS_ERR_OR_NULL(pd[i].dev)) {
>> +			dev_pm_domain_detach(pd[i].dev, true);
>> +			pd[i].dev = NULL;
>> +		}
>> +	}
>> +}
>> +
>> +static int pm_vdec_power_domain_init(struct aml_vdec_hw *hw)
>> +{
>> +	int i, err;
>> +	const struct power_manager_s *pm = hw->pm;
>> +	struct pm_pd_s *pd = pm->pd_data;
>> +
>> +	mutex_init(&hw->pm_mutex);
>> +
>> +	for (i = 0; i < VDEC_MAX; i++) {
>> +		pd[i].dev = dev_pm_domain_attach_by_name(hw->dev, pd[i].name);
>> +		if (IS_ERR_OR_NULL(pd[i].dev)) {
>> +			err = PTR_ERR(pd[i].dev);
>> +			dev_dbg(hw->dev, "Get %s failed, pm-domain: %d\n",
>> +				pd[i].name, err);
>> +			pd[i].dev = NULL;
>> +			continue;
>> +		}
>> +
>> +		pd[i].link = device_link_add(hw->dev, pd[i].dev,
>> +					     DL_FLAG_PM_RUNTIME |
>> +					     DL_FLAG_STATELESS);
>> +		if (IS_ERR_OR_NULL(pd[i].link)) {
>> +			dev_err(hw->dev, "Adding %s device link failed!\n", pd[i].name);
>> +			goto err_release_pm;
>> +		}
>> +
>> +		dev_dbg(hw->dev, "power domain: name: %s, dev: %p, link: %p\n",
>> +			pd[i].name, pd[i].dev, pd[i].link);
>> +	}
>> +
>> +	return 0;
>> +err_release_pm:
>> +	pm_vdec_power_domain_release(hw);
>> +	return -ENODEV;
>> +}
>> +
>> +static void dos_local_config(struct aml_vdec_hw *hw, bool is_on, int id)
>> +{
>> +	if (is_on) {
>> +		usleep_range(20, 100);
>> +
>> +		switch (id) {
>> +		case VDEC:
>> +			regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_VDEC, 0);
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0xfffffffc);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_VDEC, 0);
>
> dos_local_config() is the name of the function, but I'm guessing you are
> performing a reset. Can you name your helper in a way someone can undertand what
> they are used for?
This helper controls the internal clock gating of the DOS hardware. In 
addition to enabling the external clocks, the driver also needs to open 
this internal gate before accessing the DOS
domain. I will rename the helper to make its purpose clearer.
>
>> +			break;
>> +		case HVDEC:
>> +			regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_HEVC, 0);
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0xffffffff);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_HEVC, 0);
>> +			break;
>> +		default:
>> +			dev_info(hw->dev, "%s on, not found id %d\n", __func__, id);
>> +			break;
>> +		}
>> +	} else {
>> +		switch (id) {
>> +		case VDEC:
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0xfffffffc);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_VDEC, 0xffffffffUL);
>> +			break;
>> +		case HVDEC:
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0xffffffff);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_SW_RESET3, 0);
>> +			usleep_range(20, 100);
>> +			regmap_write(hw->map[DOS_BUS], DOS_MEM_PD_HEVC, 0xffffffffUL);
>> +			break;
>> +		default:
>> +			dev_info(hw->dev, "%s off, not found id %d\n", __func__, id);
>> +			break;
>> +		}
>> +	}
>> +
>> +	dev_dbg(hw->dev, "%s end, id %d, is_on %d\n", __func__, id, is_on);
>> +}
>> +
>> +static void pm_vdec_power_domain_power_on(struct aml_vdec_hw *hw, int id)
>> +{
>> +	const struct power_manager_s *pm = hw->pm;
>> +	struct device *dev = pm->pd_data[id].dev;
>> +	struct clk_bulk_data *gate_node = NULL;
>> +	int ret = 0;
>> +
>> +	if (id == VDEC)
>> +		gate_node = vdec_get_clk_by_name(hw, "vdec");
>> +	else if (id == HVDEC)
>> +		gate_node = vdec_get_clk_by_name(hw, "hvdec");
>> +
>> +	if (gate_node) {
>> +		ret = clk_prepare_enable(gate_node->clk);
>> +		if (ret) {
>> +			dev_err(hw->dev, "failed to enable %s clock: %d\n",
>> +				gate_node->id, ret);
>> +		} else {
>> +			if (id == VDEC) {
>> +				clk_set_rate(gate_node->clk, 499999992);
> No, don't hardcode clock settings like this. Split the entire PM addition,
> someone need to give a deep look into this specifically and I'm not an expert.
> But something is strangely complicated in your implementation.
OK, I'll rework this. I should to put the required frequency of the 
hardware in platform data.
>
>> +				dev_dbg(hw->dev, "after set, vdec clock is %lu Hz\n",
>> +					clk_get_rate(gate_node->clk));
>> +			}
>> +			dev_dbg(hw->dev, "the %-15s clock on\n", gate_node->id);
>> +		}
>> +	} else {
>> +		dev_info(hw->dev, "clk %d, unreachable\n", id);
>> +		ret = -ENODEV;
>> +	}
>> +
>> +	if (!ret && dev) {
>> +		ret = pm_runtime_resume_and_get(dev);
>> +		if (ret < 0)
>> +			dev_err(hw->dev, "failed to power on %s domain: %d\n",
>> +				pm->pd_data[id].name, ret);
>> +		else
>> +			dev_dbg(dev, "dev: %p link %p the %-15s power on\n",
>> +				dev, pm->pd_data[id].link, pm->pd_data[id].name);
>> +	}
>> +
>> +	/*
>> +	 * Do not touch the DOS registers when the clock or the power
>> +	 * domain could not be enabled, the MMIO access would abort.
>> +	 */
>> +	if (!ret)
>> +		dos_local_config(hw, 1, id);
>> +}
>> +
>> +static void pm_vdec_power_domain_power_off(struct aml_vdec_hw *hw, int id)
>> +{
>> +	const struct power_manager_s *pm = hw->pm;
>> +	struct device *dev = pm->pd_data[id].dev;
>> +	struct clk_bulk_data *gate_node = NULL;
>> +
>> +	dos_local_config(hw, 0, id);
>> +
>> +	if (dev) {
>> +		pm_runtime_put_sync(dev);
>> +		dev_dbg(dev, "dev: %p link %p the %-15s power off\n",
>> +			dev, pm->pd_data[id].link, pm->pd_data[id].name);
>> +	}
>> +
>> +	if (id == VDEC)
>> +		gate_node = vdec_get_clk_by_name(hw, "vdec");
>> +	else if (id == HVDEC)
>> +		gate_node = vdec_get_clk_by_name(hw, "hvdec");
>> +
>> +	if (gate_node) {
>> +		clk_disable_unprepare(gate_node->clk);
>> +		dev_dbg(hw->dev, "the %-15s clock off\n", gate_node->id);
>> +	} else {
>> +		dev_info(hw->dev, "clk %d, unreachable\n", id);
>> +	}
>> +}
>> +
>> +static void vdec_poweron(struct aml_vdec_hw *hw, enum vdec_type_e core)
>> +{
>> +	if (core >= VDEC_MAX)
>> +		return;
>> +
>> +	mutex_lock(&hw->pm_mutex);
>> +	if (!hw->pm->pd_data[core].dev)
>> +		goto out;
>> +
>> +	hw->pm->pd_data[core].ref_count++;
>> +	if (hw->pm->pd_data[core].ref_count > 1)
>> +		goto out;
>> +
>> +	hw->pm->power_on(hw, core);
>> +
>> +out:
>> +	mutex_unlock(&hw->pm_mutex);
>> +}
>> +
>> +static void vdec_poweroff(struct aml_vdec_hw *hw, enum vdec_type_e core)
>> +{
>> +	if (core >= VDEC_MAX)
>> +		return;
>> +
>> +	mutex_lock(&hw->pm_mutex);
>> +	if (hw->pm->pd_data[core].ref_count == 0)
>> +		goto out;
>> +
>> +	hw->pm->pd_data[core].ref_count--;
>> +	if (hw->pm->pd_data[core].ref_count > 0)
>> +		goto out;
>> +
>> +	hw->pm->power_off(hw, core);
>> +
>> +out:
>> +	mutex_unlock(&hw->pm_mutex);
>> +}
>> +
>> +int vdec_enable(struct aml_vdec_hw *hw)
>> +{
>> +	vdec_poweron(hw, VDEC);
>> +
>> +	return 0;
>> +}
>> +
>> +int vdec_disable(struct aml_vdec_hw *hw)
>> +{
>> +	vdec_poweroff(hw, VDEC);
>> +
>> +	return 0;
>> +}
>> +
>> +static const struct power_manager_s pm[] = {
>> +	[AML_PM_PD] = {
>> +		.pd_data    = vdec_domain_data,
>> +		.init        = pm_vdec_power_domain_init,
>> +		.release    = pm_vdec_power_domain_release,
>> +		.power_on    = pm_vdec_power_domain_power_on,
>> +		.power_off    = pm_vdec_power_domain_power_off,
>> +	},
>> +};
>> +
>> +static irqreturn_t vdec_irq_handler(int irq, void *priv)
>> +{
>> +	struct aml_vdec_dev *dev = (struct aml_vdec_dev *)priv;
>> +	struct aml_vdec_hw *hw = dev->dec_hw;
>> +	irqreturn_t ret = IRQ_NONE;
>> +
>> +	if (hw->hw_ops.irq_handler)
>> +		ret = hw->hw_ops.irq_handler(irq, priv);
>> +
>> +	return ret;
>> +}
>> +
>> +static irqreturn_t vdec_threaded_isr_handler(int irq, void *priv)
>> +{
>> +	struct aml_vdec_dev *dev = (struct aml_vdec_dev *)priv;
>> +	struct aml_vdec_hw *hw = dev->dec_hw;
>> +	irqreturn_t ret = IRQ_HANDLED;
>> +
>> +	mutex_lock(&hw->ctx_mutex);
>> +	if (hw->hw_ops.irq_threaded_func && hw->curr_ctx)
>> +		ret = hw->hw_ops.irq_threaded_func(irq, priv);
>> +	mutex_unlock(&hw->ctx_mutex);
>> +
>> +	return ret;
>> +}
>> +
>> +struct aml_vdec_hw *vdec_get_hw(void *priv)
>> +{
>> +	struct aml_vdec_dev *dev = (struct aml_vdec_dev *)priv;
>> +
>> +	return dev->dec_hw;
>> +}
>> +
>> +static const struct regmap_config dos_regmap_conf = {
> This is a pretty simple layout, any rationale for the regmap? When you do big
> patches, you loose the ability to document your choices in the commit message.

The DOS registers are accessed from the hard IRQ handler, threaded IRQ 
handler, watchdog/job_abort and the normal device_run path. Some 
operations are read-modify-write updates.

I'll split the patch in the next version and explain the reason in the 
commit msg.

>
>> +	.reg_bits = 32,
>> +	.val_bits = 32,
>> +	.reg_stride = 4,
>> +	.max_register = 0x10000,
>> +	.use_raw_spinlock = true,
>> +};
>> +
>> +static const struct regmap_config dmc_regmap_conf = {
>> +	.reg_bits = 32,
>> +	.val_bits = 32,
>> +	.reg_stride = 4,
>> +	.max_register = 0x20,
>> +};
>> +
>> +int dev_request_hw_resources(void *priv)
>> +{
>> +	struct aml_vdec_dev *dev = (struct aml_vdec_dev *)priv;
>> +	struct aml_vdec_hw *hw;
>> +	struct platform_device *pdev;
>> +	struct device_node *sm_np;
>> +	void __iomem *reg_base[MAX_REG_BUS];
>> +	struct resource res;
>> +	int i;
>> +	int ret = -1;
> Christmas tree when possible, apply everywhere.
Ok, I'll check the style everywhere.
>
>> +
>> +	if (!dev || !dev->dec_hw)
>> +		return -1;
> Sounds like a programming error, in that case either very bad, BUG_ON, or bad,
> WARN_ON please.
Ok, got that.
>
>> +
>> +	pdev = dev->plat_dev;
>> +	hw = dev->dec_hw;
>> +	hw->dev = &pdev->dev;
>> +	mutex_init(&hw->ctx_mutex);
>> +
>> +	hw->dec_irq = platform_get_irq(pdev, IRQ_VDEC);
> I think there is a devm variant, otherwise you just leak it and have to have
> cleanup gotos.
As far as I'm concerned, platform_get_irq() only gets the IRQ number 
from the platform resources. But I'm not sure if it will allocate other 
resources. Use devm helpers and variant should be safer.
>
>> +	if (hw->dec_irq < 0) {
>> +		dev_err(&pdev->dev, "get irq failed\n");
>> +		return hw->dec_irq;
>> +	}
>> +	ret = devm_request_threaded_irq(&pdev->dev, hw->dec_irq, vdec_irq_handler,
>> +					vdec_threaded_isr_handler, IRQF_ONESHOT,
>> +					"vdec", dev);
>> +	if (ret) {
>> +		dev_err(&pdev->dev, "failed to install irq %d (%d)",
>> +			hw->dec_irq, ret);
>> +		return -1;
>> +	}
>> +
>> +	for (i = 0; i < MAX_REG_BUS; i++) {
>> +		if (of_address_to_resource(pdev->dev.of_node, i, &res)) {
>> +			dev_err(&pdev->dev, "of_address_to_resource %d failed\n", i);
>> +			return -EINVAL;
>> +		}
>> +		reg_base[i] = devm_ioremap_resource(&pdev->dev, &res);
>> +
>> +		if (IS_ERR(reg_base[i]))
>> +			return PTR_ERR(reg_base[i]);
>> +
>> +		if (i == DOS_BUS) {
>> +			hw->map[i] = devm_regmap_init_mmio(&pdev->dev, reg_base[i],
>> +							   &dos_regmap_conf);
>> +		} else if (i == DMC_BUS) {
>> +			hw->map[i] = devm_regmap_init_mmio(&pdev->dev, reg_base[i],
>> +							   &dmc_regmap_conf);
>> +		}
>> +
>> +		if (IS_ERR(hw->map[i]))
>> +			return PTR_ERR(hw->map[i]);
>> +
>> +		dev_dbg(&pdev->dev, "%s, res start %llx, end %llx, iomap: %p\n",
>> +			__func__, (unsigned long long)res.start,
>> +			(unsigned long long)res.end, reg_base[i]);
>> +	}
>> +	hw->canvas = meson_canvas_get(&pdev->dev);
> Was about to comment on missing put, but there its not ref-counted, please make
> sure the lifetime is correct, its an unsafe piece of driver lib here.
Right, meson_canvas_get() returns an unmanaged drvdata pointer and only 
drops the OF/device references before returning it.
I will add a proper consumer-supplier device link between the VDEC 
device and the canvas provider.
>
>> +	if (IS_ERR_OR_NULL(hw->canvas))
>> +		return PTR_ERR(hw->canvas);
>> +
>> +	sm_np = of_parse_phandle(pdev->dev.of_node, "amlogic,secure-monitor", 0);
>> +	if (!sm_np)
>> +		return -ENODEV;
>> +
>> +	hw->sec_fw = meson_sm_get(sm_np);
>> +	of_node_put(sm_np);
>> +	if (IS_ERR(hw->sec_fw))
>> +		return PTR_ERR(hw->sec_fw);
>> +
>> +	hw->pm = &pm[dev->pvdec_data->power_type];
>> +	if (hw->pm->init) {
>> +		ret = hw->pm->init(hw);
>> +		if (ret < 0) {
>> +			dev_err(&pdev->dev, "power mgr init failed!\n");
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	ret = vdec_clock_gate_init(hw);
>> +	if (ret) {
>> +		dev_err(&pdev->dev, "clk bulk init failed!\n");
>> +		goto err_init;
>> +	}
>> +
>> +	ret = aml_tee_fw_preload(hw);
>> +	if (ret)
>> +		goto err_init;
>> +
>> +	dev_dbg(&pdev->dev, "##Amlogic hw resource init OK##\n");
>> +
>> +	return 0;
>> +
>> +err_init:
>> +	/* undo the power domain attach done by hw->pm->init() above */
>> +	if (hw->pm->release)
>> +		hw->pm->release(hw);
>> +	return ret;
>> +}
>> +
>> +void dev_destroy_hw_resources(void *priv)
>> +{
>> +	struct aml_vdec_dev *dev = (struct aml_vdec_dev *)priv;
>> +	struct aml_vdec_hw *hw;
>> +
>> +	if (!dev || !dev->dec_hw)
>> +		return;
>> +
>> +	hw = dev->dec_hw;
>> +
>> +	if (hw->pm->release)
>> +		hw->pm->release(hw);
>> +
>> +	dev_dbg(hw->dev, "##Amlogic hw resource release OK##\n");
> There is no comment, so I don't have a lot of context at this point, but aren't
> you leaking everything here? Should a destroy be symmetrical with the request
> function? This this function guaranteed to be called if the above failed? Please
> document a bit, I have no crystal ball.
Most resources acquired by dev_request_hw_resources() are devm-managed: 
IRQ, MMIO mappings, regmaps and clocks are released automatically. The 
TEE component was released instancely after the firmware loaded.
The only resource that requires explicit cleanup is the PM domain attach 
and its device links, which is undone by pm->release in both the error 
path and dev_destroy_hw_resources(). As I mentioned above, I will add 
the device link to the canvas so an unlink is needed after added.
I will add comments to explain this asymmetry and the lifetime of 
canvas, secure-monitor and the TEE preloaded firmware.
>
>> +}
>> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_hw.h b/drivers/media/platform/amlogic/vdec/aml_vdec_hw.h
>> new file mode 100644
>> index 000000000000..b7b585af72a7
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_hw.h
>> @@ -0,0 +1,161 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#ifndef _AML_VDEC_HW_H_
>> +#define _AML_VDEC_HW_H_
>> +
>> +#include <linux/module.h>
>> +#include <linux/clk.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/of.h>
>> +#include <linux/pm_domain.h>
>> +#include <linux/pm_runtime.h>
>> +#include <linux/delay.h>
>> +#include <linux/regmap.h>
>> +#include <linux/interrupt.h>
>> +#include <linux/soc/amlogic/meson-canvas.h>
>> +#include <linux/firmware/meson/meson_sm.h>
>> +#include "reg_defines.h"
>> +
>> +#define VDEC_FIFO_ALIGN     8
>> +#define VLD_PADDING_SIZE    1024
>> +
>> +/**
>> + * struct aml_vdec_hw_ops - codec mode specific operations for hw
>> + * @irq_handler: mandatory call when the ISR triggers
>> + * @irq_threaded_func: mandatory call for the threaded ISR
>> + * @canvas_alloc: Alloc canvas for curr frame
>> + * @canvas_free: Release canvas.
>> + * @config_canvas: Config for curr frame, such as w/h, Y/UV start addr etc.
>> + */
>> +struct aml_vdec_hw_ops {
>> +	irqreturn_t (*irq_handler)(int irq, void *priv);
>> +	irqreturn_t (*irq_threaded_func)(int irq, void *priv);
>> +	int (*canvas_alloc)(u8 *canvas_index);
>> +	void (*canvas_free)(u8 canvas_index);
>> +	void (*config_canvas)(u8 canvas_index,
>> +			      ulong addr, u32 width, u32 height,
>> +			      u32 wrap, u32 blkmode, u32 endian);
>> +};
>> +
>> +/**
>> + * enum vdec_type_e - Type of decoder hardware.
>> + */
>> +enum vdec_type_e {
>> +	VDEC = 0,
>> +	HVDEC,
>> +	VDEC_MAX,
>> +};
>> +
>> +/**
>> + * enum vdec_irq_num - Definition of the irq.
>> + */
>> +enum vdec_irq_num {
>> +	IRQ_HVDEC = 0,
>> +	IRQ_VDEC,
>> +	IRQ_2,
>> +	IRQ_MAX,
>> +};
>> +
>> +/**
>> + * enum vdec_type_e - Type of decoder clock.
>> + */
>> +enum clk_type_e {
>> +	CLK_DOS = 0,
>> +	CLK_VDEC,
>> +	CLK_HVDEC,
>> +	CLK_MAX,
>> +};
>> +
>> +/**
>> + * enum aml_power_type_e - Type of decoder power.
>> + */
>> +enum aml_power_type_e {
>> +	AML_PM_PD = 0,
>> +};
>> +
>> +/**
>> + * enum mm_bus_e - Type of decoder hardware bus.
>> + */
>> +enum mm_bus_e {
>> +	DOS_BUS = 0,
>> +	DMC_BUS,
>> +	MAX_REG_BUS
>> +};
>> +
>> +/**
>> + * struct pm_pd_s - power domain definition
>> + * @name: Power domain name.
>> + * @dev: Pointer to device structure.
>> + * @mutex: Pointer to device_link structure.
>> + * @ref_count: Curr power domain instance ref count.
>> + */
>> +struct pm_pd_s {
>> +	u8 *name;
>> +	struct device *dev;
>> +	struct device_link *link;
>> +	int ref_count;
>> +};
>> +
>> +/**
>> + * struct aml_vdec_hw - decoder hardware resources definition
>> + * @pdev: Pointer to struct platform_device.
>> + * @dev: Pointer to struct device.
>> + * @regs: Reg base for dos/dmc hardware.
>> + * @pm_mutex: Mutex for pm->pd_data.
>> + * @pm: Pointer to struct power_manager_s.
>> + * @hw_ops: Hardware resource operation functions. See struct aml_vdec_hw_ops.
>> + * @gates: Clk instance used by curr decoder context.
>> + * @dec_irq: Irq registered.
>> + * @curr_ctx: Pointer to curr decoder context.
>> + * @init_ctx: Instance initializing the hardware before its first frame.
>> + * @ctx_mutex: Mutex for curr_ctx, to protect the curr_ctx in threaded_irq and
>> + *  device_run.
>> + */
>> +struct aml_vdec_hw {
>> +	struct platform_device *pdev;
>> +	struct device *dev;
>> +	struct regmap *map[MAX_REG_BUS];
>> +	struct mutex pm_mutex;
>> +	struct meson_canvas *canvas;
>> +	struct meson_sm_firmware *sec_fw;
>> +	const struct power_manager_s *pm;
>> +	struct aml_vdec_hw_ops hw_ops;
>> +	struct clk_bulk_data gates[CLK_MAX];
>> +	int dec_irq;
>> +	void *curr_ctx;
>> +	void *init_ctx;
>> +	struct mutex ctx_mutex;
>> +};
>> +
>> +/**
>> + * struct power_manager_s - Power manager & opertion function
>> + * @pd_data: Pointer to struct pm_pd_s
>> + * @init: Power manager init.
>> + * @release: Power manager release.
>> + * @power_on: Power on for decoder hw.
>> + * @power_off: Power off for decoder hw.
>> + */
>> +struct power_manager_s {
>> +	struct pm_pd_s *pd_data;
>> +	int (*init)(struct aml_vdec_hw *hw);
>> +	void (*release)(struct aml_vdec_hw *hw);
>> +	void (*power_on)(struct aml_vdec_hw *hw, int id);
>> +	void (*power_off)(struct aml_vdec_hw *hw, int id);
>> +};
>> +
>> +int dev_request_hw_resources(void *priv);
>> +void dev_destroy_hw_resources(void *priv);
>> +struct aml_vdec_hw *vdec_get_hw(void *priv);
>> +u32 read_dos_reg(struct aml_vdec_hw *hw, u32 reg_addr);
>> +int vdec_enable(struct aml_vdec_hw *hw);
>> +int vdec_disable(struct aml_vdec_hw *hw);
>> +void dos_enable(struct aml_vdec_hw *hw);
>> +void aml_start_vdec_hw(struct aml_vdec_hw *hw);
>> +void aml_stop_vdec_hw(struct aml_vdec_hw *hw);
>> +void aml_vdec_reset_core(struct aml_vdec_hw *hw);
>> +void aml_vdec_set_curr_ctx(struct aml_vdec_hw *hw, void *ctx);
>> +
>> +#endif
>> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_platform.c b/drivers/media/platform/amlogic/vdec/aml_vdec_platform.c
>> new file mode 100644
>> index 000000000000..60d20efb1d74
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_platform.c
>> @@ -0,0 +1,81 @@
>> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#include "aml_vdec_platform.h"
>> +#include "aml_vdec_hw.h"
>> +#include "h264.h"
>> +
>> +static struct aml_video_fmt aml_s4_video_formats[] = {
>> +	{
>> +		.name = "H.264",
>> +		.fourcc = V4L2_PIX_FMT_H264_SLICE,
>> +		.type = AML_FMT_DEC,
>> +		.align = 64,
>> +		.is_10_bit_support = 0,
>> +		.codec_type = CODEC_TYPE_H264,
>> +		.num_planes = 1,
>> +		.stepwise = {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
>> +			AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
> Use ".var = " notation, so we know what you are setting , see other drivers.
Ok, got it.
>
>> +	},
>> +	{
>> +		.name = "NV21M",
>> +		.fourcc = V4L2_PIX_FMT_NV21M,
>> +		.type = AML_FMT_FRAME,
>> +		.align = 64,
>> +		.codec_type = CODEC_TYPE_FRAME,
>> +		.num_planes = 2,
>> +		.stepwise = {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
>> +			AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
>> +	},
>> +	{
>> +		.name = "NV21",
>> +		.fourcc = V4L2_PIX_FMT_NV21,
>> +		.type = AML_FMT_FRAME,
>> +		.align = 64,
>> +		.codec_type = CODEC_TYPE_FRAME,
>> +		.num_planes = 1,
>> +		.stepwise = {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
>> +			AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
>> +	},
>> +	{
>> +		.name = "NV12M",
>> +		.fourcc = V4L2_PIX_FMT_NV12M,
>> +		.type = AML_FMT_FRAME,
>> +		.align = 64,
>> +		.codec_type = CODEC_TYPE_FRAME,
>> +		.num_planes = 2,
>> +		.stepwise = {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
>> +			AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
>> +
>> +	},
>> +	{
>> +		.name = "NV12",
>> +		.fourcc = V4L2_PIX_FMT_NV12,
>> +		.type = AML_FMT_FRAME,
>> +		.align = 64,
>> +		.codec_type = CODEC_TYPE_FRAME,
>> +		.num_planes = 1,
>> +		.stepwise = {AML_VDEC_MIN_W, AML_VDEC_1080P_MAX_W, 2,
>> +			AML_VDEC_MIN_H, AML_VDEC_1080P_MAX_H, 2},
>> +	},
>> +};
>> +
>> +const struct aml_codec_ops aml_S4_dec_ops[] = {
>> +	[CODEC_TYPE_H264] = {
>> +		.init = aml_h264_init,
>> +		.exit = aml_h264_exit,
>> +		.run = aml_h264_dec_run,
>> +	},
>> +};
>> +
>> +const struct aml_dev_platform_data aml_vdec_s4_pdata = {
>> +	.codec_ops = aml_S4_dec_ops,
>> +	.dec_fmt = aml_s4_video_formats,
>> +	.num_fmts = ARRAY_SIZE(aml_s4_video_formats),
>> +	.power_type = AML_PM_PD,
>> +	.req_hw_resource = dev_request_hw_resources,
>> +	.destroy_hw_resource = dev_destroy_hw_resources,
>> +};
>> +
>> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_platform.h b/drivers/media/platform/amlogic/vdec/aml_vdec_platform.h
>> new file mode 100644
>> index 000000000000..a167abfe7b51
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_platform.h
>> @@ -0,0 +1,46 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#ifndef AML_VDEC_PLATFORM_H_
>> +#define AML_VDEC_PLATFORM_H_
>> +
>> +#include <linux/videodev2.h>
>> +#include "aml_vdec_drv.h"
>> +
>> +/**
>> + * struct aml_codec_ops - codec mode specific operations
>> + * @init: Used for decoder initialization.
>> + * @exit: If needed, can be used to undo the .init phase.
>> + * @run: Start a single decoding job. Called from atomic context.
>> + * Caller should ensure that a pair of buffers is ready and the
>> + * hardware is powered on and clk is enabled. Returns zero if OK,
>> + * a negative value in error cases.
>> + */
>> +struct aml_codec_ops {
>> +	int (*init)(void *priv);
>> +	void (*exit)(void *priv);
>> +	int (*run)(void *priv);
>> +};
>> +
>> +/**
>> + * struct aml_dev_platform_data - compatible data for each chip.
>> + * @dec_fmt: Support dec format.
>> + * @codec_ops: Codec operation function.
>> + * @req_hw_resource: Operation function to request the hardware resource.
>> + * @destroy_hw_resource: Operation function to release the hardware resource.
>> + * @power_type: Type of power that the current chip need. See aml_power_type_e.
>> + */
>> +struct aml_dev_platform_data {
>> +	const struct aml_codec_ops *codec_ops;
>> +	const struct aml_video_fmt *dec_fmt;
>> +	int num_fmts;
>> +	int (*req_hw_resource)(void *priv);
>> +	void (*destroy_hw_resource)(void *priv);
>> +	int power_type;
>> +};
>> +
>> +extern const struct aml_dev_platform_data aml_vdec_s4_pdata;
>> +
>> +#endif
>> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.c b/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.c
>> new file mode 100644
>> index 000000000000..9af9eae88fb8
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.c
>> @@ -0,0 +1,249 @@
>> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +#include <linux/tee_drv.h>
>> +#include <linux/firmware.h>
> To be sane, put that TEE/Fimrware loading in its own patch.
OK, got it.
>
>> +
>> +#include "aml_vdec_tee_fw.h"
>> +#include "aml_vdec_drv.h"
>> +
>> +#define VIDEO_DEC_H264_MULTI	15
>> +
>> +#define CORE_VDEC_LEGENCY	0
>> +
>> +#define FIRMWARE_PATH		"video_ucode.bin"
>> +#define ONCE_SENT_SIZE		(1024 * 128)
>> +#define UCODE_HEADER_SIZE	(1024 * 32)
>> +
>> +#define TEEC_SUCCESS		0x0
>> +#define TEEC_ERROR_BUSY	0xffff000d
>> +#define FIRMWARE_CMD_PROCESS	0
>> +
>> +#define TEE_SMC_FUNCID_LOAD_VIDEO_FW	15
>> +#define TEE_SMC_LOAD_VIDEO_FW \
>> +	ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL, ARM_SMCCC_SMC_32, \
>> +			ARM_SMCCC_OWNER_TRUSTED_OS, TEE_SMC_FUNCID_LOAD_VIDEO_FW)
>> +
>> +#define PTA_LOAD_FW UUID_INIT(0x526fc4fc, 0x7ee6, 0x4a12, \
>> +			0x96, 0xe3, 0x83, 0xda, 0x95, 0x65, 0xbc, 0xe8)
>> +
>> +#define TEE_PARAM_NUM	4
>> +
>> +static struct aml_tee_fw firmware[] = {
>> +	[CODEC_TYPE_H264] = {
>> +		.fw_format = VIDEO_DEC_H264_MULTI,
>> +		.core = CORE_VDEC_LEGENCY,
>> +		.is_swap = 1,
>> +	},
>> +};
>> +
>> +static int optee_ctx_match(struct tee_ioctl_version_data *ver, const void *data)
>> +{
>> +	return (ver->impl_id == TEE_IMPL_ID_OPTEE);
>> +}
>> +
>> +static void prepare_tee_grgs(size_t firmware_size, struct tee_param *param0,
>> +			     struct tee_param *param1)
>> +{
>> +	memset(param0, 0, TEE_PARAM_NUM * sizeof(*param0));
>> +	memset(param1, 0, TEE_PARAM_NUM * sizeof(*param1));
>> +
>> +	param0[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT;
>> +	param0[0].u.value.a = firmware_size;
>> +
>> +	param0[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT;
>> +
>> +	param0[2].attr = TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
>> +	param0[3].attr = TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
>> +
>> +	param1[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT;
>> +	param1[0].u.memref.size = firmware_size;
>> +
>> +	param1[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
>> +	param1[2].attr = TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
>> +	param1[3].attr = TEE_IOCTL_PARAM_ATTR_TYPE_NONE;
>> +}
>> +
>> +static int tee_pta_invoke_cmd(struct aml_vdec_hw *hw, struct tee_context *ctx,
>> +			      uuid_t uuid, u32 cmd, void *firmware_data,
>> +			      struct tee_param *param_init,
>> +			      struct tee_param *param_invoke)
>> +{
>> +	int ret = 0;
>> +	struct tee_ioctl_open_session_arg sess_arg = { 0 };
>> +	struct tee_ioctl_invoke_arg inv_arg = { 0 };
>> +	u32 sent_size = 0;
>> +	u32 fw_size = 0;
>> +	struct tee_shm *shm = NULL;
>> +	void *shm_va = NULL;
>> +
>> +	fw_size = param_invoke[0].u.memref.size;
>> +
>> +	shm = tee_shm_alloc_kernel_buf(ctx, ONCE_SENT_SIZE);
>> +	if (IS_ERR(shm)) {
>> +		dev_info(hw->dev, "Failed to allocate shared memory size %d\n",
>> +			 ONCE_SENT_SIZE);
>> +		ret = PTR_ERR(shm);
>> +		goto out;
>> +	}
>> +
>> +	shm_va = tee_shm_get_va(shm, 0);
>> +	if (IS_ERR(shm_va)) {
>> +		dev_info(hw->dev, "Failed to get VA for shared memory\n");
>> +		ret = PTR_ERR(shm_va);
>> +		goto free_shm;
>> +	}
>> +
>> +	/* Open session */
>> +	memcpy(sess_arg.uuid, uuid.b, TEE_IOCTL_UUID_LEN);
>> +	sess_arg.clnt_login = TEE_IOCTL_LOGIN_PUBLIC;
>> +	sess_arg.num_params = TEE_PARAM_NUM;
>> +	ret = tee_client_open_session(ctx, &sess_arg, param_init);
>> +	if (ret < 0 || sess_arg.ret != TEEC_SUCCESS) {
>> +		dev_info(hw->dev,
>> +			 "%s open session failed, cmd = %u, ret = %d, res = 0x%x, origin = 0x%x\n",
>> +			 __func__, cmd, ret, sess_arg.ret, sess_arg.ret_origin);
>> +		if (!ret)
>> +			ret = sess_arg.ret;
>> +		goto free_shm;
>> +	}
>> +
>> +	inv_arg.func = cmd;
>> +	inv_arg.session = sess_arg.session;
>> +	inv_arg.num_params = TEE_PARAM_NUM;
>> +
>> +	while (sent_size < fw_size) {
>> +		memset(shm_va, 0, ONCE_SENT_SIZE);
>> +		if (fw_size - sent_size > ONCE_SENT_SIZE) {
>> +			memcpy(shm_va, (firmware_data + sent_size),
>> +			       ONCE_SENT_SIZE);
>> +			param_invoke[0].u.memref.size = ONCE_SENT_SIZE;
>> +		} else {
>> +			memcpy(shm_va, (firmware_data + sent_size),
>> +			       fw_size - sent_size);
>> +			param_invoke[0].u.memref.size = (fw_size - sent_size);
>> +		}
>> +		param_invoke[0].u.memref.shm = shm;
>> +		ret = tee_client_invoke_func(ctx, &inv_arg, param_invoke);
>> +		if (ret < 0 || (inv_arg.ret != TEEC_SUCCESS && inv_arg.ret != TEEC_ERROR_BUSY)) {
>> +			dev_info(hw->dev,
>> +				 "%s invoke func failed, cmd = %u, ret= %d, res = 0x%x, origin = 0x%x\n",
>> +				 __func__, cmd, ret, inv_arg.ret,
>> +				 inv_arg.ret_origin);
>> +			if (!ret)
>> +				ret = inv_arg.ret;
>> +			goto close_session;
>> +		}
>> +		sent_size += param_invoke[0].u.memref.size;
>> +	}
>> +close_session:
>> +	tee_client_close_session(ctx, sess_arg.session);
>> +free_shm:
>> +	tee_shm_free(shm);
>> +out:
>> +	return ret;
>> +}
>> +
>> +int load_firmware(struct aml_vdec_hw *hw, u32 type)
>> +{
>> +	int ret = -1;
>> +	struct aml_tee_fw *video_fw;
>> +
>> +	if (type >= CODEC_TYPE_FRAME) {
>> +		dev_info(hw->dev, "codec type %d invalid\n", type);
>> +		return ret;
>> +	}
>> +	video_fw = &firmware[type];
>> +
>> +	meson_sm_call(hw->sec_fw, SM_LOAD_VIDEO_FW, &ret,
>> +		      video_fw->fw_format, video_fw->core,
>> +		      video_fw->is_swap, 0, 0);
>> +	if (ret < 0)
>> +		dev_err(hw->dev, "loading fw type %d core %d, ret %x\n",
>> +			video_fw->fw_format, video_fw->core, ret);
>> +
>> +	return ret;
>> +}
>> +
>> +static int get_firmware(struct device *dev, const char *path,
>> +			void **data, size_t *size)
>> +{
>> +	const struct firmware *fw = NULL;
>> +	int ret;
>> +	void *buf;
>> +
>> +	ret = request_firmware(&fw, path, dev);
>> +	if (ret)
>> +		return ret;
>> +
>> +	if (fw->size <= UCODE_HEADER_SIZE) {
>> +		release_firmware(fw);
>> +		return -EINVAL;
>> +	}
>> +
>> +	/* get rid of the first 32K bytes plaintext */
>> +	*size = fw->size - UCODE_HEADER_SIZE;
>> +	buf = kvzalloc(*size, GFP_KERNEL);
>> +	if (!buf) {
>> +		release_firmware(fw);
>> +		return -ENOMEM;
>> +	}
>> +
>> +	memcpy(buf, fw->data + UCODE_HEADER_SIZE, *size);
>> +	release_firmware(fw);
>> +
>> +	*data = buf;
>> +
>> +	return 0;
>> +}
>> +
>> +static int pass_firmware_to_tee(struct aml_vdec_hw *hw)
>> +{
>> +	int ret;
>> +	struct tee_context *ctx = NULL;
>> +	uuid_t uuid = PTA_LOAD_FW;
>> +	struct tee_param param_init[TEE_PARAM_NUM];
>> +	struct tee_param param_invoke[TEE_PARAM_NUM];
>> +	void *firmware_data;
>> +	size_t firmware_size;
>> +
>> +	ret = get_firmware(hw->dev, FIRMWARE_PATH,
>> +			   &firmware_data, &firmware_size);
>> +	if (ret) {
>> +		dev_info(hw->dev, "Failed get firmware %s from FS\n",
>> +			 FIRMWARE_PATH);
>> +		return ret;
>> +	}
>> +
>> +	ctx = tee_client_open_context(NULL, optee_ctx_match, NULL, NULL);
>> +	if (IS_ERR(ctx)) {
>> +		dev_info(hw->dev, "Failed to open TEE context\n");
>> +		ret = PTR_ERR(ctx);
>> +		goto free_firmware;
>> +	}
>> +
>> +	prepare_tee_grgs(firmware_size, param_init, param_invoke);
>> +
>> +	ret = tee_pta_invoke_cmd(hw, ctx, uuid, FIRMWARE_CMD_PROCESS,
>> +				 firmware_data, param_init, param_invoke);
>> +	if (ret)
>> +		dev_info(hw->dev, "TEE firmware processing failed, ret = %d\n",
>> +			 ret);
>> +
>> +	tee_client_close_context(ctx);
>> +free_firmware:
>> +	kvfree(firmware_data);
>> +	return ret;
>> +}
>> +
>> +int aml_tee_fw_preload(struct aml_vdec_hw *hw)
>> +{
>> +	int ret;
>> +
>> +	ret = pass_firmware_to_tee(hw);
>> +	if (ret)
>> +		dev_err(hw->dev, "Failed to preload firmware via TEE\n");
>> +
>> +	return ret;
>> +}
>> diff --git a/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.h b/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.h
>> new file mode 100644
>> index 000000000000..04b47e8f8654
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/aml_vdec_tee_fw.h
>> @@ -0,0 +1,27 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#ifndef AML_VDEC_TEE_FW_H_
>> +#define AML_VDEC_TEE_FW_H_
>> +
>> +#include "aml_vdec_hw.h"
>> +
>> +/**
>> + * struct aml_tee_fw - specify the firmware format for each dec type
>> + * @fw_format: Specify firmware format for current decoder.
>> + * @core: Specify which hardware core is needed.
>> + * @is_swap: Specify if the swap memory is needed.
>> + */
>> +struct aml_tee_fw {
>> +	u32 fw_format;
>> +	u32 core;
>> +	u32 is_swap;
>> +};
>> +
>> +int aml_tee_fw_preload(struct aml_vdec_hw *hw);
>> +int load_firmware(struct aml_vdec_hw *hw, u32 type);
>> +
>> +#endif
>> +
>> diff --git a/drivers/media/platform/amlogic/vdec/h264.c b/drivers/media/platform/amlogic/vdec/h264.c
>> new file mode 100644
>> index 000000000000..7ec7af73d44c
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/h264.c
>> @@ -0,0 +1,2209 @@
>> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#include <media/v4l2-h264.h>
>> +#include <linux/vmalloc.h>
>> +#include <linux/overflow.h>
>> +#include "aml_vdec.h"
>> +#include "aml_vdec_hw.h"
>> +#include "h264.h"
>> +
>> +#define INVALID_POC 0xffffffff
>> +
>> +#define H264_SLICE_HEADER_DONE		0x1
>> +#define H264_SLICE_DATA_DONE		0x2
>> +
>> +#define H264_MAX_COL_BUF			32
>> +#define H264_MAX_CANVAS_POS			26
>> +
>> +#define DECODER_TIMEOUT_MS			500
>> +
>> +#define COL_BUFFER_MARGIN			2
>> +#define COL_SIZE_FOR_ONE_MB			96
>> +
>> +struct vdec_h264_stateless_ctrl_ref {
>> +	const struct v4l2_ctrl_h264_decode_params *decode;
>> +	const struct v4l2_ctrl_h264_scaling_matrix *scaling;
>> +	const struct v4l2_ctrl_h264_sps *sps;
>> +	const struct v4l2_ctrl_h264_pps *pps;
>> +};
>> +
>> +enum SliceType {
>> +	P_SLICE = 0,
>> +	B_SLICE = 1,
>> +	I_SLICE = 2,
>> +	SP_SLICE = 3,
>> +	SI_SLICE = 4,
>> +	MAX_SLICE_TYPES = 5
>> +};
>> +
>> +#define I_Slice                               2
>> +#define P_Slice                               5
>> +#define B_Slice                               6
>> +#define P_Slice_0                             0
>> +#define B_Slice_1                             1
>> +#define I_Slice_7                             7
>> +
>> +/* Used by firmware */
> Mind making a dedicated firmware interface header and using a namspec for
> clarity?
I will rename them to make it clear that they are part of the firmware 
interface.
>
>> +union param {
>> +	struct {
>> +		unsigned short data[RPM_END - RPM_BEGIN];
>> +	} l;
>> +	struct {
>> +		unsigned short dump[DPB_OFFSET];
>> +		unsigned short dpb_base[FRAME_IN_DPB << 3];
>> +
>> +		unsigned short dpb_max_buffer_frame;
>> +		unsigned short actual_dpb_size;
>> +
>> +		unsigned short colocated_buf_status;
>> +
>> +		unsigned short num_forward_short_term_reference_pic;
>> +		unsigned short num_short_term_reference_pic;
>> +		unsigned short num_reference_pic;
>> +
>> +		unsigned short current_dpb_index;
>> +		unsigned short current_decoded_frame_num;
>> +		unsigned short current_reference_frame_num;
>> +
>> +		unsigned short l0_size;
>> +		unsigned short l1_size;
>> +		/**
>> +		 * [6:5] : nal_ref_idc
>> +		 * [4:0] : nal_unit_type
>> +		 */
>> +		unsigned short NAL_info_mmco;
>> +		/**
>> +		 * [1:0] : 00 - top field, 01 - bottom field,
>> +		 *         10 - frame, 11 - mbaff frame
>> +		 */
>> +		unsigned short picture_structure_mmco;
>> +		unsigned short frame_num;
>> +		unsigned short pic_order_cnt_lsb;
>> +
>> +		unsigned short num_ref_idx_l0_active_minus1;
>> +		unsigned short num_ref_idx_l1_active_minus1;
>> +
>> +		unsigned short PrevPicOrderCntLsb;
>> +		unsigned short PreviousFrameNum;
>> +
>> +		/* 32 bits variables */
>> +		unsigned short delta_pic_order_cnt_bottom[2];
>> +		unsigned short delta_pic_order_cnt_0[2];
>> +		unsigned short delta_pic_order_cnt_1[2];
>> +
>> +		unsigned short PrevPicOrderCntMsb[2];
>> +		unsigned short PrevFrameNumOffset[2];
>> +
>> +		unsigned short frame_pic_order_cnt[2];
>> +		unsigned short top_field_pic_order_cnt[2];
>> +		unsigned short bottom_field_pic_order_cnt[2];
>> +
>> +		unsigned short colocated_mv_addr_start[2];
>> +		unsigned short colocated_mv_addr_end[2];
>> +		unsigned short colocated_mv_wr_addr[2];
>> +	} dpb;
>> +	struct {
>> +		unsigned short dump[MMCO_OFFSET];
>> +
>> +		/* array base address for offset_for_ref_frame */
>> +		unsigned short offset_for_ref_frame_base[128];
>> +
>> +		/**
>> +		 * 0 - Index in DPB
>> +		 * 1 - Picture Flag
>> +		 *  [2] : 0 - short term reference,
>> +		 *			1 - long term reference
>> +		 *  [1] : bottom field
>> +		 *  [0] : top field
>> +		 * 2 - Picture Number (short term or long term) low 16 bits
>> +		 * 3 - Picture Number (short term or long term) high 16 bits
>> +		 */
>> +		unsigned short reference_base[128];
>> +
>> +		/* command and parameter, until command is 3 */
>> +		unsigned short l0_reorder_cmd[REORDER_CMD_MAX];
>> +		unsigned short l1_reorder_cmd[REORDER_CMD_MAX];
>> +
>> +		/* command and parameter, until command is 0 */
>> +		unsigned short mmco_cmd[44];
>> +
>> +		unsigned short l0_base[40];
>> +		unsigned short l1_base[40];
>> +	} mmco;
>> +	struct {
>> +		/* from ucode lmem, do not change this struct */
>> +	} p;
>> +};
>> +
>> +struct h264_canvas {
>> +	int canvas_pos;
>> +	int poc;
>> +};
>> +
>> +struct h264_decode_buf_spec {
>> +	struct v4l2_h264_dpb_entry *dpb;
>> +	int canvas_pos;
>> +	u32 dpb_index;
>> +	int poc;
>> +	int col_buf_index;
>> +	u8 y_canvas_index;
>> +	u8 u_canvas_index;
>> +	u8 v_canvas_index;
>> +	u8 used;
>> +	u8 long_term_flag;
>> +	u8 canvas_allocated;
>> +	u8 valid;
>> +	dma_addr_t y_dma_addr;
>> +	dma_addr_t c_dma_addr;
>> +};
>> +
>> +#define REORDERING_COMMAND_MAX_SIZE	33
>> +struct slice {
>> +	int frame_num;
>> +	/*modification */
>> +	int slice_type;
>> +	int num_ref_idx_l0;
>> +	int num_ref_idx_l1;
>> +	int first_mb_in_slice;
>> +	int ref_pic_list_reordering_flag[2];
>> +	int modification_of_pic_nums_idc[2][REORDERING_COMMAND_MAX_SIZE];
>> +	int abs_diff_pic_num_minus1[2][REORDERING_COMMAND_MAX_SIZE];
>> +	int long_term_pic_idx[2][REORDERING_COMMAND_MAX_SIZE];
>> +	unsigned char dec_ref_pic_marking_buffer_valid;
>> +};
>> +
>> +struct aml_h264_ctx {
>> +	struct aml_vdec_ctx *v4l2_ctx;
>> +	u8 init_flag;
>> +	u8 new_pic_flag;
>> +	u8 mc_cpu_loaded;
>> +	u8 param_set;
>> +	u8 colocated_buf_num;
>> +	u8 reg_iqidct_control_init_flag;
>> +	u32 reg_iqidct_control;
>> +	u32 reg_vcop_ctrl_reg;
>> +	u32 reg_rv_ai_mb_count;
>> +	u32 vld_dec_control;
>> +	u32 save_avscratch_f;
>> +	u32 seq_info;
>> +	u32 decode_pic_count;
>> +	union param dpb_param;
>> +	u32 dec_status;
>> +	struct slice mslice;
>> +	struct h264_decode_buf_spec curr_spec;
>> +	struct h264_decode_buf_spec ref_list0[V4L2_H264_NUM_DPB_ENTRIES + 1];
>> +	struct h264_decode_buf_spec ref_list1[V4L2_H264_NUM_DPB_ENTRIES + 1];
>> +	struct h264_decode_buf_spec ref_list0_unreordered[V4L2_H264_NUM_DPB_ENTRIES + 1];
>> +	struct h264_decode_buf_spec ref_list1_unreordered[V4L2_H264_NUM_DPB_ENTRIES + 1];
>> +	u8 list_size[2];
>> +	u32 canvas_pos_map;
>> +	struct h264_canvas ref_canvas[V4L2_H264_NUM_DPB_ENTRIES + 1];
>> +	dma_addr_t lmem_phy_addr;
>> +	void *lmem_addr;
>> +	dma_addr_t mc_cpu_paddr;
>> +	void *mc_cpu_vaddr;
>> +	dma_addr_t cma_alloc_addr;
>> +	void *cma_alloc_vaddr;
>> +	dma_addr_t collated_cma_addr;
>> +	dma_addr_t collated_cma_addr_end;
>> +	void *collated_cma_vaddr;
>> +	dma_addr_t workspace_offset;
>> +	void *workspace_vaddr;
>> +	u32 col_buf_alloc_size;
>> +	u32 one_col_buf_size;
>> +	u32 colocated_buf_map;
>> +	int colocated_buf_poc[H264_MAX_COL_BUF];
>> +
>> +	u32 frame_width;
>> +	u32 frame_height;
>> +	u32 mb_width;
>> +	u32 mb_height;
>> +	u32 mb_total;
>> +	u32 max_num_ref_frames;
>> +
>> +	struct vdec_h264_stateless_ctrl_ref ctrl_ref;
>> +};
>> +
>> +static inline int get_flag(u32 flag, u32 mask)
>> +{
>> +	return (flag & mask) ? 1 : 0;
>> +}
>> +
>> +static inline void write_lmem(unsigned short *base, u32 offset, u32 value)
>> +{
>> +	base[offset] = value;
>> +}
>> +
>> +static inline uint32_t spec2canvas(struct h264_decode_buf_spec *buf_spec)
>> +{
>> +	return (buf_spec->v_canvas_index << 16) |
>> +		(buf_spec->u_canvas_index << 8) |
>> +		(buf_spec->y_canvas_index << 0);
>> +}
>> +
>> +static int h264_prepare_input(struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_vdec_hw *hw = vdec_get_hw(ctx->dev);
>> +	struct vb2_v4l2_buffer *src;
>> +	struct vb2_buffer *vb;
>> +	dma_addr_t src_dma;
>> +	u32 payload_size;
>> +	int dummy;
>> +
>> +	src = v4l2_m2m_next_src_buf(ctx->fh.m2m_ctx);
>> +	if (!src) {
>> +		dev_info(hw->dev, "no input buffer available!\n");
>> +		return -1;
>> +	}
>> +	vb = &src->vb2_buf;
>> +	payload_size = vb2_get_plane_payload(vb, 0);
>> +	src_dma = vb2_dma_contig_plane_dma_addr(vb, 0);
>> +
>> +	if (payload_size > vb2_plane_size(vb, 0))
>> +		payload_size = vb2_plane_size(vb, 0);
>> +
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 0);
>> +	/* reset VLD fifo for all vdec */
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0,
>> +		     (1 << 5) | (1 << 4) | (1 << 3));
>> +	regmap_write(hw->map[DOS_BUS], DOS_SW_RESET0, 0);
>> +	regmap_write(hw->map[DOS_BUS], POWER_CTL_VLD, 1 << 4);
>> +
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_START_PTR, src_dma);
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_END_PTR,
>> +		     (src_dma + payload_size));
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CURR_PTR,
>> +		     round_down(src_dma, VDEC_FIFO_ALIGN));
>> +
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 1);
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 0);
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_BUF_CNTL, 2);
>> +
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_RP,
>> +		     round_down(src_dma, VDEC_FIFO_ALIGN));
>> +
>> +	dummy = min_t(unsigned long, payload_size + VLD_PADDING_SIZE,
>> +		      vb2_plane_size(vb, 0));
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_WP,
>> +		     round_down((src_dma + dummy), VDEC_FIFO_ALIGN));
>> +
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_BUF_CNTL, 3);
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_BUF_CNTL, 2);
>> +
>> +	regmap_write(hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL,
>> +		     (0x11 << 16) | (1 << 10) | (7 << 3));
>> +
>> +	regmap_write(hw->map[DOS_BUS], AV_SCRATCH_1, 0x0);
>> +	regmap_write(hw->map[DOS_BUS], H264_DECODE_INFO, (1 << 13));
>> +	regmap_write(hw->map[DOS_BUS], H264_DECODE_SIZE, payload_size);
>> +	regmap_write(hw->map[DOS_BUS], VIFF_BIT_CNT, payload_size * 8);
>> +
>> +	return 0;
>> +}
>> +
>> +static int config_sps_params(struct aml_h264_ctx *h264_ctx,
>> +			     unsigned short *sps_base,
>> +			     const struct v4l2_ctrl_h264_sps *sps)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	struct aml_vdec_hw *hw = vdec_get_hw(ctx->dev);
>> +	u32 cfg_tmp = 0;
>> +	u32 frame_size;
>> +	u32 offset = 0;
>> +	unsigned short data_tmp[0x100];
>> +	int i, ii;
>> +
>> +	memset(sps_base, 0, 0x100);
>> +	memset(data_tmp, 0, sizeof(data_tmp));
>> +
>> +	h264_ctx->frame_width = (sps->pic_width_in_mbs_minus1 + 1) << 4;
>> +	h264_ctx->frame_height = (sps->pic_height_in_map_units_minus1 + 1) << 4;
>> +
>> +	/*
>> +	 * The bitstream is untrusted: make sure the frame size derived
>> +	 * from the SPS fits the resolution configured on the capture
>> +	 * queue, otherwise the hardware would write decoded frames
>> +	 * out of the bounds of the DMA buffers.
>> +	 */
>> +	if (h264_ctx->frame_width > ctx->pix_fmt[AML_FMT_DST].width ||
>> +	    h264_ctx->frame_height > ctx->pix_fmt[AML_FMT_DST].height) {
>> +		dev_info(&ctx->dev->plat_dev->dev,
>> +			 "SPS dimensions %ux%u exceed capture format %ux%u\n",
>> +			 h264_ctx->frame_width, h264_ctx->frame_height,
>> +			 ctx->pix_fmt[AML_FMT_DST].width,
>> +			 ctx->pix_fmt[AML_FMT_DST].height);
>> +		return -EINVAL;
>> +	}
>> +
>> +	data_tmp[offset] = PARAM_BASE_VAL;
>> +	offset += 2;
>> +
>> +	data_tmp[offset++] = GET_SPS_PROFILE_IDC(sps->profile_idc);
>> +
>> +	data_tmp[offset++] = GET_SPS_SEQ_PARAM_SET_ID(sps->seq_parameter_set_id) |
>> +	    GET_SPS_LEVEL_IDC(sps->level_idc);
>> +
>> +	if (sps->profile_idc >= 100) {
>> +		data_tmp[offset++] = GET_SPS_CHROMA_FORMAT_IDC(sps->chroma_format_idc);
>> +
>> +		data_tmp[offset++] = ((sps->chroma_format_idc ^ 1) << 1);
>> +
>> +		data_tmp[offset++] = sps->bit_depth_luma_minus8;
>> +
>> +		data_tmp[offset++] = sps->bit_depth_chroma_minus8;
>> +	}
>> +
>> +	data_tmp[offset++] = GET_SPS_LOG2_MAX_FRAME_NUM(sps->log2_max_frame_num_minus4);
>> +	data_tmp[offset++] = GET_SPS_PIC_ORDER_TYPE(sps->pic_order_cnt_type);
>> +
>> +	if (sps->pic_order_cnt_type == 0) {
>> +		data_tmp[offset++] =
>> +			GET_SPS_PIC_ORDER_CNT_LSB(sps->log2_max_pic_order_cnt_lsb_minus4);
>> +	} else if (sps->pic_order_cnt_type == 1) {
>> +		data_tmp[offset++] =
>> +			get_flag(sps->flags,
>> +				 V4L2_H264_SPS_FLAG_DELTA_PIC_ORDER_ALWAYS_ZERO);
>> +		data_tmp[offset++] =
>> +			GET_SPS_OFFSET_FOR_NONREF_PIC_LOW(sps->offset_for_non_ref_pic);
>> +		data_tmp[offset++] =
>> +			GET_SPS_OFFSET_FOR_NONREF_PIC_HIGH(sps->offset_for_non_ref_pic);
>> +		data_tmp[offset++] =
>> +			GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_LOW(sps->offset_for_top_to_bottom_field);
>> +		data_tmp[offset++] =
>> +			GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_HIGH(sps->offset_for_top_to_bottom_field);
>> +		data_tmp[offset++] = sps->num_ref_frames_in_pic_order_cnt_cycle;
>> +	}
>> +
>> +	data_tmp[offset++] = GET_SPS_NUM_REF_FRAMES(sps->max_num_ref_frames) |
>> +	    GET_SPS_GAPS_ALLOWED_FLAG(get_flag(sps->flags,
>> +					       V4L2_H264_SPS_FLAG_GAPS_IN_FRAME_NUM_VALUE_ALLOWED));
>> +
>> +	data_tmp[offset++] = GET_SPS_PIC_WIDTH_IN_MBS(sps->pic_width_in_mbs_minus1);
>> +
>> +	data_tmp[offset++] = GET_SPS_PIC_HEIGHT_IN_MBS(sps->pic_height_in_map_units_minus1);
>> +	data_tmp[offset++] =
>> +		GET_SPS_DIRECT_8X8_FLAGS
>> +				(get_flag(sps->flags,
>> +					  V4L2_H264_SPS_FLAG_DIRECT_8X8_INFERENCE)) |
>> +	    GET_SPS_MB_ADAPTIVE_FRAME_FIELD_FLAGS
>> +				(get_flag(sps->flags,
>> +					  V4L2_H264_SPS_FLAG_MB_ADAPTIVE_FRAME_FIELD)) |
>> +	    GET_SPS_FRAME_MBS_ONLY_FLAGS(get_flag(sps->flags,
>> +						  V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY));
>> +
>> +	for (i = 0; i < 0x100; i += 4) {
>> +		for (ii = 0; ii < 4; ii++)
>> +			sps_base[i + 3 - ii] = data_tmp[i + ii];
>> +	}
>> +
>> +	frame_size = (sps->pic_width_in_mbs_minus1 + 1) * (sps->pic_height_in_map_units_minus1 + 1);
>> +	cfg_tmp = (get_flag(sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY) << 31) |
>> +				(sps->max_num_ref_frames << 24) | (frame_size << 8) |
>> +				(sps->pic_width_in_mbs_minus1 + 1);
>> +	regmap_write(hw->map[DOS_BUS], AV_SCRATCH_1, cfg_tmp);
>> +	h264_ctx->seq_info = cfg_tmp;
>> +
>> +	cfg_tmp = 0;
>> +	cfg_tmp = (get_flag(sps->flags, V4L2_H264_SPS_FLAG_DIRECT_8X8_INFERENCE) << 15) |
>> +				(sps->chroma_format_idc);
>> +	regmap_write(hw->map[DOS_BUS], AV_SCRATCH_2, cfg_tmp);
>> +
>> +	cfg_tmp = 0;
>> +	cfg_tmp = (sps->max_num_ref_frames << 8) | (sps->level_idc);
>> +	regmap_write(hw->map[DOS_BUS], AV_SCRATCH_B, cfg_tmp);
>> +
>> +	cfg_tmp = ((sps->level_idc & 0xff) << 7) |
>> +	    (get_flag(sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY) << 2);
>> +	regmap_write(hw->map[DOS_BUS], NAL_SEARCH_CTL,
>> +		     read_dos_reg(hw, NAL_SEARCH_CTL) | cfg_tmp);
>> +
>> +	h264_ctx->mb_width = (sps->pic_width_in_mbs_minus1 + 4) & 0xfffffffc;
>> +	h264_ctx->mb_height = (sps->pic_height_in_map_units_minus1 + 4) & 0xfffffffc;
>> +
>> +	h264_ctx->mb_total = h264_ctx->mb_width * h264_ctx->mb_height;
>> +
>> +	/* Multiple mb_total by 2 for interlaced/mbaff streams,
>> +	 * the col buffer is allocated per frame
>> +	 */
>> +	if (!get_flag(sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY))
>> +		h264_ctx->mb_total *= 2;
>> +
>> +	h264_ctx->max_num_ref_frames = clamp(sps->max_num_ref_frames,
>> +					     0, V4L2_H264_NUM_DPB_ENTRIES);
>> +
>> +	return 0;
>> +}
>> +
>> +static void config_pps_params(struct aml_h264_ctx *h264_ctx,
>> +			      unsigned short *pps_base,
>> +			      const struct v4l2_ctrl_h264_pps *pps)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	struct aml_vdec_hw *hw = vdec_get_hw(ctx->dev);
>> +	u32 offset = 0;
>> +	unsigned short data_tmp[0x100];
>> +	u32 max_reference_size = V4L2_H264_NUM_DPB_ENTRIES;
>> +	u32 max_list_size;
>> +	int i, ii;
>> +
>> +	memset(pps_base, 0, 0x100);
>> +	memset(data_tmp, 0, sizeof(data_tmp));
>> +
>> +	data_tmp[offset++] = PARAM_BASE_VAL;
>> +
>> +	data_tmp[offset++] =
>> +		GET_PPS_PIC_PARAM_SET_ID(pps->pic_parameter_set_id) |
>> +	    GET_PPS_SEQ_PARAM_SET_ID(pps->seq_parameter_set_id) |
>> +	    GET_PPS_ENTROPY_CODING_MODE_FLAG
>> +			(get_flag(pps->flags,
>> +				  V4L2_H264_PPS_FLAG_ENTROPY_CODING_MODE)) |
>> +	    GET_PPS_PIC_ORDER_PRESENT_FLAG
>> +			(get_flag(pps->flags,
>> +				  V4L2_H264_PPS_FLAG_BOTTOM_FIELD_PIC_ORDER_IN_FRAME_PRESENT));
>> +
>> +	data_tmp[offset++] =
>> +		GET_PPS_WEIGHTED_BIPRED_IDC(pps->weighted_bipred_idc) |
>> +		GET_PPS_WEIGHTED_PRED_FLAG(get_flag(pps->flags,
>> +						    V4L2_H264_PPS_FLAG_WEIGHTED_PRED)) |
>> +		GET_PPS_NUM_IDX_REF_L1_MINUS1(pps->num_ref_idx_l1_default_active_minus1) |
>> +		GET_PPS_NUM_IDX_REF_L0_MINUS1(pps->num_ref_idx_l0_default_active_minus1);
>> +
>> +	data_tmp[offset++] = GET_PPS_INIT_QS_MINUS26(pps->pic_init_qs_minus26) |
>> +	    GET_PPS_INIT_QP_MINUS26(pps->pic_init_qp_minus26);
>> +
>> +	data_tmp[offset] =
>> +	    GET_PPS_CHROMA_QP_INDEX_OFFSET(pps->chroma_qp_index_offset) |
>> +	    GET_PPS_DEBLOCK_FILTER_CTRL_PRESENT_FLAG
>> +				(get_flag(pps->flags,
>> +					  V4L2_H264_PPS_FLAG_DEBLOCKING_FILTER_CONTROL_PRESENT)) |
>> +	    GET_PPS_CONSTRAIN_INTRA_PRED_FLAG
>> +				(get_flag(pps->flags,
>> +					  V4L2_H264_PPS_FLAG_CONSTRAINED_INTRA_PRED)) |
>> +	    GET_PPS_REDUNDANT_PIC_CNT_PRESENT_FLAG
>> +	    (get_flag(pps->flags,
>> +		      V4L2_H264_PPS_FLAG_REDUNDANT_PIC_CNT_PRESENT));
>> +	if (get_flag(pps->flags, V4L2_H264_PPS_FLAG_TRANSFORM_8X8_MODE |
>> +	     V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT))
>> +		data_tmp[offset] |= (1 << 11);
>> +	offset++;
>> +
>> +	data_tmp[offset++] =
>> +		GET_PPS_SCALING_MATRIX_PRESENT_FLAG(get_flag
>> +						    (pps->flags,
>> +						    V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT)) |
>> +		GET_PPS_TRANSFORM_8X8_FLAG(get_flag(pps->flags,
>> +						    V4L2_H264_PPS_FLAG_TRANSFORM_8X8_MODE));
>> +
>> +	data_tmp[offset++] =
>> +		GET_PPS_GET_SECOND_CHROMA_QP_OFFSET(pps->second_chroma_qp_index_offset);
>> +
>> +	max_list_size = (pps->num_ref_idx_l1_default_active_minus1 + 1) +
>> +	    (pps->num_ref_idx_l0_default_active_minus1 + 1);
>> +
>> +	h264_ctx->max_num_ref_frames = max_list_size > h264_ctx->max_num_ref_frames ?
>> +						max_list_size : h264_ctx->max_num_ref_frames;
>> +
>> +	regmap_write(hw->map[DOS_BUS], AV_SCRATCH_0,
>> +		     ((h264_ctx->max_num_ref_frames + 1) << 24) |
>> +		     (max_reference_size << 16) | (max_reference_size << 8));
>> +
>> +	for (i = 0; i < 0x100; i += 4) {
>> +		for (ii = 0; ii < 4; ii++)
>> +			pps_base[i + 3 - ii] = data_tmp[i + ii];
>> +	}
>> +}
>> +
>> +static int h264_config_params(struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)ctx->codec_priv;
>> +	unsigned short *p_sps_base, *p_pps_base;
>> +	struct vdec_h264_stateless_ctrl_ref *ctrls = &h264_ctx->ctrl_ref;
>> +	const struct v4l2_ctrl_h264_sps *sps = ctrls->sps;
>> +	const struct v4l2_ctrl_h264_pps *pps = ctrls->pps;
>> +	int ret;
>> +
>> +	p_sps_base = (unsigned short *)(h264_ctx->workspace_vaddr +
>> +		MEM_SPS_BASE + sps->seq_parameter_set_id * 0x400);
>> +	p_pps_base = (unsigned short *)(h264_ctx->workspace_vaddr +
>> +		MEM_PPS_BASE + pps->pic_parameter_set_id * 0x200);
>> +
>> +	dev_dbg(&ctx->dev->plat_dev->dev, "%s sps id %d, pps id %d\n",
>> +		__func__, sps->seq_parameter_set_id, pps->pic_parameter_set_id);
>> +
>> +	ret = config_sps_params(h264_ctx, p_sps_base, sps);
>> +	if (ret)
>> +		return ret;
>> +
>> +	config_pps_params(h264_ctx, p_pps_base, pps);
>> +
>> +	return 0;
>> +}
>> +
>> +static int config_decode_canvas(struct aml_vdec_hw *hw,
>> +				struct h264_decode_buf_spec *buf_spec,
>> +				u32 mb_width, u32 mb_height)
>> +{
>> +	int blkmode = 0x0;
>> +	int ret;
>> +
>> +	ret = meson_canvas_alloc(hw->canvas, &buf_spec->y_canvas_index);
>> +	if (ret) {
>> +		dev_err(hw->dev, "failed to alloc y canvas (%d)\n", ret);
>> +		return ret;
>> +	}
>> +
>> +	ret = meson_canvas_alloc(hw->canvas, &buf_spec->u_canvas_index);
>> +	if (ret) {
>> +		dev_err(hw->dev, "failed to alloc u canvas (%d)\n", ret);
>> +		meson_canvas_free(hw->canvas, buf_spec->y_canvas_index);
>> +		return ret;
>> +	}
>> +	buf_spec->v_canvas_index = buf_spec->u_canvas_index;
>> +	buf_spec->canvas_allocated = 1;
>> +
>> +	/* config y canvas */
>> +	meson_canvas_config(hw->canvas,
>> +			    buf_spec->y_canvas_index, buf_spec->y_dma_addr,
>> +			    mb_width << 4, mb_height << 4,
>> +			    MESON_CANVAS_WRAP_NONE, MESON_CANVAS_BLKMODE_LINEAR,
>> +			    MESON_CANVAS_ENDIAN_SWAP64);
>> +	regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_CANVAS_BLK32,
>> +		     (1 << 11) | /* canvas_blk32_wr */
>> +		     (blkmode << 10) |	/* canvas_blk32 */
>> +		     (1 << 8) |	/* canvas_index_wr */
>> +		     (buf_spec->y_canvas_index << 0)	/* canvas index */
>> +	    );
>> +
>> +	/* config uv canvas */
>> +	meson_canvas_config(hw->canvas,
>> +			    buf_spec->u_canvas_index, buf_spec->c_dma_addr,
>> +			    mb_width << 4, mb_height << 3,
>> +			    MESON_CANVAS_WRAP_NONE, MESON_CANVAS_BLKMODE_LINEAR,
>> +			    MESON_CANVAS_ENDIAN_SWAP64);
>> +	regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_CANVAS_BLK32,
>> +		     (1 << 11) | /* canvas_blk32_wr */
>> +		     (blkmode << 10) |	/* canvas_blk32 */
>> +		     (1 << 8) |	/* canvas_index_wr */
>> +		     (buf_spec->u_canvas_index << 0)	/* canvas index */
>> +	    );
>> +
>> +	if (buf_spec->canvas_pos < 0) {
>> +		dev_err(hw->dev, "invalid canvas_pos, skip ANC canvas config\n");
>> +		meson_canvas_free(hw->canvas, buf_spec->y_canvas_index);
>> +		meson_canvas_free(hw->canvas, buf_spec->u_canvas_index);
>> +		buf_spec->canvas_allocated = 0;
>> +		return -EINVAL;
>> +	}
>> +	regmap_write(hw->map[DOS_BUS], ANC0_CANVAS_ADDR + (buf_spec->canvas_pos << 2),
>> +		     spec2canvas(buf_spec));
>> +
>> +	return 0;
>> +}
>> +
>> +static int allocate_colocate_buf(struct aml_h264_ctx *h264_ctx, int poc)
>> +{
>> +	int i;
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +
>> +	for (i = 0; i < h264_ctx->colocated_buf_num; i++) {
>> +		if (((h264_ctx->colocated_buf_map >> i) & 0x1) == 0) {
>> +			h264_ctx->colocated_buf_map |= (1U << i);
>> +			break;
>> +		}
>> +	}
>> +
>> +	if (i == h264_ctx->colocated_buf_num)
>> +		return -1;
>> +
>> +	h264_ctx->colocated_buf_poc[i] = poc;
>> +	dev_dbg(&ctx->dev->plat_dev->dev, "%s colocated_buf_index %d poc %d\n",
>> +		__func__, i, h264_ctx->colocated_buf_poc[i]);
>> +
>> +	return i;
>> +}
>> +
>> +static void release_colocate_buf(struct aml_h264_ctx *h264_ctx, int index)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +
>> +	if (index >= 0) {
>> +		if (index >= h264_ctx->colocated_buf_num) {
>> +			dev_dbg
>> +			    (&ctx->dev->plat_dev->dev,
>> +				 "%s error, index %d is bigger than buf count %d\n",
>> +			     __func__, index, h264_ctx->max_num_ref_frames);
>> +		} else {
>> +			if (((h264_ctx->colocated_buf_map >> index) & 0x1) == 0x1) {
>> +				h264_ctx->colocated_buf_map &= (~(1U << index));
>> +				dev_dbg
>> +				    (&ctx->dev->plat_dev->dev,
>> +				     "%s colocated_buf_index %d released poc %d\n",
>> +				     __func__, index,
>> +				     h264_ctx->colocated_buf_poc[index]);
>> +			}
>> +			h264_ctx->colocated_buf_poc[index] = INVALID_POC;
>> +		}
>> +	}
>> +}
>> +
>> +static int get_col_buf_index_by_poc(struct aml_h264_ctx *h264_ctx, int poc)
>> +{
>> +	int idx;
>> +
>> +	for (idx = 0; idx < h264_ctx->colocated_buf_num; idx++) {
>> +		if (((h264_ctx->colocated_buf_map >> idx) & 0x1) &&
>> +		    h264_ctx->colocated_buf_poc[idx] == poc)
>> +			break;
>> +	}
>> +
>> +	if (idx == h264_ctx->colocated_buf_num)
>> +		idx = -1;
>> +
>> +	return idx;
>> +}
>> +
>> +static int alloc_colocate_cma(struct aml_h264_ctx *h264_ctx,
>> +			      struct aml_vdec_ctx *ctx)
>> +{
>> +	int alloc_size = 0;
>> +	int i;
>> +	struct aml_vdec_hw *hw;
>> +	gfp_t gfp = GFP_KERNEL | GFP_DMA32;
>> +
>> +	if (h264_ctx->collated_cma_vaddr) {
>> +		/*
>> +		 * The buffer was allocated with the per-MB size derived from
>> +		 * the first-seen resolution, but the hardware writes colocated
>> +		 * data for the *current* resolution. A mid-stream resolution
>> +		 * growth without streamoff and streamon would overflow the
>> +		 * allocation
>> +		 */
>> +		if (h264_ctx->mb_total * 96 > h264_ctx->one_col_buf_size) {
>> +			dev_err(&ctx->dev->plat_dev->dev,
>> +				"resolution grew beyond the allocated colocate buffer\n");
>> +			return -1;
>> +		}
>> +		return 0;
>> +	}
>> +
>> +	hw = vdec_get_hw(ctx->dev);
>> +	if (!hw)
>> +		return -1;
>> +
>> +	/* 96 :col buf size for each mb */
>> +	h264_ctx->one_col_buf_size = h264_ctx->mb_total * 96;
>> +
>> +	if (check_mul_overflow(h264_ctx->one_col_buf_size,
>> +			       (h264_ctx->max_num_ref_frames + COL_BUFFER_MARGIN),
>> +			       &alloc_size)) {
>> +		dev_err(&ctx->dev->plat_dev->dev,
>> +			"param for col cma is invalid!\n");
>> +		return -1;
>> +	}
>> +	alloc_size = PAGE_ALIGN(alloc_size);
>> +
>> +	/* The dma addr here needs be limited to 32 bit
>> +	 * since it will be given to a 32 bit registers
>> +	 */
>> +	h264_ctx->collated_cma_vaddr = dma_alloc_coherent(hw->dev, alloc_size,
>> +							  &h264_ctx->collated_cma_addr, gfp);
>> +	if (!h264_ctx->collated_cma_vaddr)
>> +		return -ENOMEM;
>> +
>> +	dev_dbg
>> +	    (&ctx->dev->plat_dev->dev,
>> +	    "collated_cma_addr = %pad, one_col_buf_size = %x alloc_size = %x\n",
>> +	     &h264_ctx->collated_cma_addr, h264_ctx->one_col_buf_size,
>> +	     alloc_size);
>> +	h264_ctx->collated_cma_addr_end =
>> +	    h264_ctx->collated_cma_addr + alloc_size;
>> +	memset(h264_ctx->collated_cma_vaddr, 0, alloc_size);
>> +	h264_ctx->col_buf_alloc_size = alloc_size;
>> +	h264_ctx->colocated_buf_map = 0;
>> +	h264_ctx->colocated_buf_num = min_t(u32,
>> +					    h264_ctx->max_num_ref_frames + COL_BUFFER_MARGIN,
>> +					    H264_MAX_COL_BUF);
>> +
>> +	for (i = 0; i < H264_MAX_COL_BUF; i++)
>> +		h264_ctx->colocated_buf_poc[i] = INVALID_POC;
>> +
>> +	return 0;
>> +}
>> +
>> +static void config_p_reflist(struct aml_h264_ctx *h264_ctx,
>> +			     struct v4l2_h264_reference *v4l2_p0_reflist,
>> +			     u32 list_size)
>> +{
>> +	struct vdec_h264_stateless_ctrl_ref *ctrls = &h264_ctx->ctrl_ref;
>> +	struct v4l2_ctrl_h264_decode_params *decode =
>> +	    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
>> +	struct v4l2_h264_dpb_entry *dpb = decode->dpb;
>> +	u8 index;
>> +	int i;
>> +
>> +	for (i = 0; i < list_size; i++) {
>> +		index = v4l2_p0_reflist[i].index;
>> +		h264_ctx->ref_list0[i].used = 1;
>> +		h264_ctx->ref_list0[i].dpb = &dpb[index];
>> +		h264_ctx->ref_list0[i].poc = dpb[index].top_field_order_cnt;
>> +		h264_ctx->ref_list0[i].long_term_flag =
>> +		    dpb[index].flags & V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM ? true : false;
>> +		h264_ctx->ref_list0[i].dpb_index = index;
>> +	}
>> +	h264_ctx->list_size[0] = list_size;
>> +}
>> +
>> +static void config_b_reflist(struct aml_h264_ctx *h264_ctx,
>> +			     struct v4l2_h264_reference *v4l2_b0_reflist,
>> +			     struct v4l2_h264_reference *v4l2_b1_reflist,
>> +			     u32 list_size)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	struct vdec_h264_stateless_ctrl_ref *ctrls = &h264_ctx->ctrl_ref;
>> +	struct v4l2_ctrl_h264_decode_params *decode =
>> +	    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
>> +	struct v4l2_h264_dpb_entry *dpb = decode->dpb;
>> +	u8 index;
>> +	int i, j;
>> +
>> +	h264_ctx->list_size[0] = list_size;
>> +	for (i = 0; i < list_size; i++) {
>> +		index = v4l2_b0_reflist[i].index;
>> +		h264_ctx->ref_list0[i].used = 1;
>> +		h264_ctx->ref_list0[i].dpb = &dpb[index];
>> +		h264_ctx->ref_list0[i].poc = dpb[index].top_field_order_cnt;
>> +		h264_ctx->ref_list0[i].long_term_flag =
>> +		    dpb[index].flags & V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM ? true : false;
>> +		h264_ctx->ref_list0[i].col_buf_index =
>> +		    get_col_buf_index_by_poc(h264_ctx, dpb[index].top_field_order_cnt);
>> +		h264_ctx->ref_list0[i].dpb_index = index;
>> +	}
>> +
>> +	h264_ctx->list_size[1] = list_size;
>> +	for (j = 0; j < list_size; j++) {
>> +		index = v4l2_b1_reflist[j].index;
>> +		h264_ctx->ref_list1[j].used = 1;
>> +		h264_ctx->ref_list1[j].dpb = &dpb[index];
>> +		h264_ctx->ref_list1[j].poc = dpb[index].top_field_order_cnt;
>> +		h264_ctx->ref_list1[j].long_term_flag =
>> +		    dpb[index].flags & V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM ? true : false;
>> +		h264_ctx->ref_list1[j].col_buf_index =
>> +			get_col_buf_index_by_poc(h264_ctx, dpb[index].top_field_order_cnt);
>> +		h264_ctx->ref_list1[j].dpb_index = index;
>> +	}
>> +
>> +	if ((h264_ctx->list_size[1] + h264_ctx->list_size[0]) < list_size)
>> +		dev_info(&ctx->dev->plat_dev->dev, "ref list incorrect list0 %d list0 %d list_size%d\n",
>> +			 h264_ctx->list_size[0], h264_ctx->list_size[1], list_size);
>> +}
>> +
>> +static int poc_is_in_dpb(int poc, const struct v4l2_h264_dpb_entry *dpb)
>> +{
>> +	int i;
>> +	int ret = 0;
>> +
>> +	for (i = 0; i < V4L2_H264_NUM_DPB_ENTRIES; i++) {
>> +		if (poc == dpb[i].top_field_order_cnt) {
>> +			ret = 1;
>> +			break;
>> +		}
>> +	}
>> +
>> +	return ret;
>> +}
>> +
>> +static int get_ref_list_size(struct aml_h264_ctx *h264_ctx, int cur_list)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	unsigned short override_flag = h264_ctx->dpb_param.l.data[REF_IDC_OVERRIDE_FLAG];
>> +	int num_ref_idx_lx_active_minus1;
>> +
>> +	if (cur_list == 0) {
>> +		num_ref_idx_lx_active_minus1 =
>> +			h264_ctx->ctrl_ref.pps->num_ref_idx_l0_default_active_minus1;
>> +		if (override_flag)
>> +			num_ref_idx_lx_active_minus1 =
>> +				h264_ctx->dpb_param.dpb.num_ref_idx_l0_active_minus1;
>> +	} else {
>> +		num_ref_idx_lx_active_minus1 =
>> +			h264_ctx->ctrl_ref.pps->num_ref_idx_l1_default_active_minus1;
>> +		if (override_flag)
>> +			num_ref_idx_lx_active_minus1 =
>> +			    h264_ctx->dpb_param.dpb.num_ref_idx_l1_active_minus1;
>> +	}
>> +	dev_dbg(&ctx->dev->plat_dev->dev, "%s get list %d size %d\n",
>> +		__func__, cur_list, num_ref_idx_lx_active_minus1 + 1);
>> +
>> +	return num_ref_idx_lx_active_minus1 + 1;
>> +}
>> +
>> +static int get_refidx_by_picnum(struct aml_h264_ctx *h264_ctx, int pic_num,
>> +				int curr_list)
>> +{
>> +	int i;
>> +	struct h264_decode_buf_spec *ref_list;
>> +
>> +	if (curr_list == 0)
>> +		ref_list = &h264_ctx->ref_list0[0];
>> +	else
>> +		ref_list = &h264_ctx->ref_list1[0];
>> +
>> +	for (i = 0; ref_list[i].dpb; i++) {
>> +		if (pic_num == ref_list[i].dpb->pic_num)
>> +			return i;
>> +	}
>> +
>> +	return -1;
>> +}
>> +
>> +static struct h264_decode_buf_spec *get_st_refpic_by_num(struct aml_h264_ctx *h264_ctx,
>> +							 int pic_num, int curr_list)
>> +{
>> +	int i;
>> +	struct h264_decode_buf_spec *ref_list;
>> +
>> +	if (curr_list == 0)
>> +		ref_list = &h264_ctx->ref_list0_unreordered[0];
>> +	else
>> +		ref_list = &h264_ctx->ref_list1_unreordered[0];
>> +
>> +	for (i = 0; ref_list[i].dpb; i++) {
>> +		if (pic_num == ref_list[i].dpb->pic_num && ref_list[i].long_term_flag == 0)
>> +			return &ref_list[i];
>> +	}
>> +
>> +	return NULL;
>> +}
>> +
>> +static struct h264_decode_buf_spec *get_lt_refpic_by_num(struct aml_h264_ctx *h264_ctx,
>> +							 int pic_num, int curr_list)
>> +{
>> +	int i;
>> +	struct h264_decode_buf_spec *ref_list;
>> +
>> +	if (curr_list == 0)
>> +		ref_list = &h264_ctx->ref_list0_unreordered[0];
>> +	else
>> +		ref_list = &h264_ctx->ref_list1_unreordered[0];
>> +
>> +	for (i = 0; ref_list[i].dpb; i++) {
>> +		if (pic_num == ref_list[i].dpb->pic_num && ref_list[i].long_term_flag == 1)
>> +			return &ref_list[i];
>> +	}
>> +
>> +	return NULL;
>> +}
>> +
>> +static void reorder_short_term(struct slice *curr_slice, int cur_list,
>> +			       int pic_num_lx, int *ref_idx_lx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx =
>> +	    container_of(curr_slice, struct aml_h264_ctx, mslice);
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	int c_idx, n_idx;
>> +	int num_ref_idx_lx_active;
>> +	struct h264_decode_buf_spec *pic_lx = NULL;
>> +	struct h264_decode_buf_spec *ref_list_reordered;
>> +
>> +	if (cur_list == 0)
>> +		ref_list_reordered = &h264_ctx->ref_list0[0];
>> +	else
>> +		ref_list_reordered = &h264_ctx->ref_list1[0];
>> +
>> +	num_ref_idx_lx_active = get_ref_list_size(h264_ctx, cur_list);
>> +	if (num_ref_idx_lx_active > V4L2_H264_NUM_DPB_ENTRIES) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value st num_ref_idx_lx_active %d\n",
>> +			num_ref_idx_lx_active);
>> +		return;
>> +	}
>> +
>> +	if (*ref_idx_lx > V4L2_H264_NUM_DPB_ENTRIES) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value st ref_idx_lx %d\n",
>> +			*ref_idx_lx);
>> +		return;
>> +	}
>> +
>> +	/* find short-term ref frame with pic_num is pic_num_lx */
>> +	pic_lx = get_st_refpic_by_num(h264_ctx, pic_num_lx, cur_list);
>> +	if (!pic_lx) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "cannot find st pic_lx for %d\n", pic_num_lx);
>> +		return;
>> +	}
>> +
>> +	if (*ref_idx_lx == get_refidx_by_picnum(h264_ctx, pic_num_lx, cur_list)) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "no need to move pic lx %d\n", *ref_idx_lx);
>> +		*ref_idx_lx = *ref_idx_lx + 1;
>> +		return;
>> +	}
>> +
>> +	for (c_idx = num_ref_idx_lx_active; c_idx > *ref_idx_lx; c_idx--)
>> +		memcpy(&ref_list_reordered[c_idx], &ref_list_reordered[c_idx - 1],
>> +		       sizeof(struct h264_decode_buf_spec));
>> +
>> +	memcpy(&ref_list_reordered[*ref_idx_lx], pic_lx, sizeof(struct h264_decode_buf_spec));
>> +	dev_dbg(&ctx->dev->plat_dev->dev, "%s : RefPicListX[%d ] = pic %p pic_num(%d)\n", __func__,
>> +		*ref_idx_lx, pic_lx, ref_list_reordered[*ref_idx_lx].dpb->pic_num);
>> +	*ref_idx_lx = *ref_idx_lx + 1;
>> +
>> +	n_idx = *ref_idx_lx;
>> +	for (c_idx = *ref_idx_lx; c_idx <= num_ref_idx_lx_active; c_idx++) {
>> +		if (ref_list_reordered[c_idx].long_term_flag || !ref_list_reordered[c_idx].dpb ||
>> +		    ref_list_reordered[c_idx].dpb->pic_num != pic_num_lx)
>> +			memcpy(&ref_list_reordered[n_idx++], &ref_list_reordered[c_idx],
>> +			       sizeof(struct h264_decode_buf_spec));
>> +	}
>> +
>> +	h264_ctx->list_size[cur_list] = num_ref_idx_lx_active;
>> +}
>> +
>> +static void reorder_long_term(struct slice *curr_slice, int cur_list,
>> +			      int lt_pic_num, int *ref_idx_lx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx =
>> +	    container_of(curr_slice, struct aml_h264_ctx, mslice);
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	int num_ref_idx_lx_active;
>> +	int c_idx, n_idx;
>> +	struct h264_decode_buf_spec *ref_list;
>> +	struct h264_decode_buf_spec *pic_lt = NULL;
>> +
>> +	if (cur_list == 0)
>> +		ref_list = &h264_ctx->ref_list0[0];
>> +	else
>> +		ref_list = &h264_ctx->ref_list1[0];
>> +
>> +	num_ref_idx_lx_active = get_ref_list_size(h264_ctx, cur_list);
>> +	if (num_ref_idx_lx_active > V4L2_H264_NUM_DPB_ENTRIES) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value lt num_ref_idx_lx_active %d\n",
>> +			num_ref_idx_lx_active);
>> +		return;
>> +	}
>> +
>> +	if (*ref_idx_lx > V4L2_H264_NUM_DPB_ENTRIES) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "incorrect value lt ref_idx_lx %d\n",
>> +			*ref_idx_lx);
>> +		return;
>> +	}
>> +
>> +	/* find long-term ref frame with pic_num is lt_pic_num */
>> +	pic_lt = get_lt_refpic_by_num(h264_ctx, lt_pic_num, cur_list);
>> +	if (!pic_lt) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "cannot find lt pic_lx for %d\n", lt_pic_num);
>> +		return;
>> +	}
>> +
>> +	if (*ref_idx_lx == get_refidx_by_picnum(h264_ctx, lt_pic_num, cur_list)) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev, "no need to move pic lx %d\n", *ref_idx_lx);
>> +		*ref_idx_lx = *ref_idx_lx + 1;
>> +		return;
>> +	}
>> +
>> +	for (c_idx = num_ref_idx_lx_active; c_idx > *ref_idx_lx; c_idx--)
>> +		memcpy(&ref_list[c_idx], &ref_list[c_idx - 1], sizeof(struct h264_decode_buf_spec));
>> +
>> +	memcpy(&ref_list[*ref_idx_lx], pic_lt, sizeof(struct h264_decode_buf_spec));
>> +	dev_dbg(&ctx->dev->plat_dev->dev, "%s : RefPicListX[%d ] = pic %p pic_num(%d)\n", __func__,
>> +		*ref_idx_lx, pic_lt, ref_list[*ref_idx_lx].dpb->pic_num);
>> +	*ref_idx_lx = *ref_idx_lx + 1;
>> +
>> +	n_idx = *ref_idx_lx;
>> +	/* Pointer dpb is NULL means this is a dummy frame store */
>> +	for (c_idx = *ref_idx_lx; c_idx <= num_ref_idx_lx_active; c_idx++) {
>> +		if (!ref_list[c_idx].long_term_flag || !ref_list[c_idx].dpb ||
>> +		    ref_list[c_idx].dpb->pic_num != lt_pic_num)
>> +			memcpy(&ref_list[n_idx++], &ref_list[c_idx],
>> +			       sizeof(struct h264_decode_buf_spec));
>> +	}
>> +
>> +	h264_ctx->list_size[cur_list] = num_ref_idx_lx_active;
>> +}
>> +
>> +static void get_modification_cmd(unsigned short *reorder_cmd,
>> +				 struct slice *curr_slice, int list)
>> +{
>> +	int i, j, val;
>> +
>> +	val = curr_slice->ref_pic_list_reordering_flag[list];
>> +	if (val) {
>> +		i = 0;
>> +		j = 0;
>> +		do {
>> +			curr_slice->modification_of_pic_nums_idc[list][i] =
>> +			    reorder_cmd[j++];
>> +			if (j >= REORDER_CMD_MAX) {
>> +				curr_slice->modification_of_pic_nums_idc[list][i] = 0;
>> +				break;
>> +			}
>> +
>> +			val = curr_slice->modification_of_pic_nums_idc[list][i];
>> +			if (val == 0 || val == 1)
>> +				curr_slice->abs_diff_pic_num_minus1[list][i] = reorder_cmd[j++];
>> +			else if (val == 2)
>> +				curr_slice->long_term_pic_idx[list][i] = reorder_cmd[j++];
>> +
>> +			i++;
>> +
>> +			if (i >= REORDERING_COMMAND_MAX_SIZE) {
>> +				curr_slice->ref_pic_list_reordering_flag[list] = 0;
>> +				break;
>> +			};
>> +			if (j >= REORDER_CMD_MAX) {
>> +				curr_slice->ref_pic_list_reordering_flag[list] = 0;
>> +				break;
>> +			};
>> +		} while (val != 3);
>> +	}
>> +}
>> +
>> +static void reorder_pics(struct aml_h264_ctx *h264_ctx,
>> +			 struct slice *curr_slice, int cur_list)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	int *modification_of_pic_nums_idc =
>> +		curr_slice->modification_of_pic_nums_idc[cur_list];
>> +	int *abs_diff_pic_num_minus1 =
>> +		curr_slice->abs_diff_pic_num_minus1[cur_list];
>> +	int *long_term_pic_idx = curr_slice->long_term_pic_idx[cur_list];
>> +	int pic_num_lx_nowarp, pic_num_lx_pred, pic_num_lx;
>> +	int curr_pic_num = curr_slice->frame_num;
>> +	int max_pic_num =
>> +	    1 << (4 + h264_ctx->ctrl_ref.sps->log2_max_frame_num_minus4);
>> +	int ref_idx_lx = 0;
>> +	int nowarp_tmp = 0;
>> +	int i;
>> +
>> +	pic_num_lx_pred = curr_pic_num;
>> +	for (i = 0; i < REORDERING_COMMAND_MAX_SIZE && modification_of_pic_nums_idc[i] != 3; i++) {
>> +		if (modification_of_pic_nums_idc[i] > 3) {
>> +			dev_info(&ctx->dev->plat_dev->dev, "error, Invalid modification_of_pic_nums_idc command\n");
>> +			break;
>> +		}
>> +
>> +		if (modification_of_pic_nums_idc[i] < 2) {
>> +			if (modification_of_pic_nums_idc[i] == 0) {
>> +				nowarp_tmp = pic_num_lx_pred - (abs_diff_pic_num_minus1[i] + 1);
>> +				pic_num_lx_nowarp = nowarp_tmp + (nowarp_tmp < 0 ? max_pic_num : 0);
>> +			} else if (modification_of_pic_nums_idc[i] == 1) {
>> +				nowarp_tmp = pic_num_lx_pred + (abs_diff_pic_num_minus1[i] + 1);
>> +				pic_num_lx_nowarp = nowarp_tmp -
>> +					(nowarp_tmp > max_pic_num ? max_pic_num : 0);
>> +			}
>> +			pic_num_lx_pred = pic_num_lx_nowarp;
>> +			if (pic_num_lx_nowarp > curr_pic_num)
>> +				pic_num_lx = pic_num_lx_nowarp - max_pic_num;
>> +			else
>> +				pic_num_lx = pic_num_lx_nowarp;
>> +
>> +			reorder_short_term(curr_slice, cur_list, pic_num_lx, &ref_idx_lx);
>> +		} else {
>> +			reorder_long_term(curr_slice, cur_list, long_term_pic_idx[i], &ref_idx_lx);
>> +		}
>> +	}
>> +}
>> +
>> +static void copy_ref_list(struct aml_h264_ctx *h264_ctx, int curr_list)
>> +{
>> +	if (curr_list == 0)
>> +		memcpy(h264_ctx->ref_list0_unreordered, h264_ctx->ref_list0,
>> +		       sizeof(h264_ctx->ref_list0));
>> +	else
>> +		memcpy(h264_ctx->ref_list1_unreordered, h264_ctx->ref_list1,
>> +		       sizeof(h264_ctx->ref_list1));
>> +}
>> +
>> +static void h264_reorder_reflists(struct aml_h264_ctx *h264_ctx)
>> +{
>> +	unsigned short *reorder_cmd;
>> +	struct slice *curr_slice = &h264_ctx->mslice;
>> +
>> +	if (curr_slice->slice_type != I_SLICE && curr_slice->slice_type != SI_SLICE) {
>> +		reorder_cmd = &h264_ctx->dpb_param.mmco.l0_reorder_cmd[0];
>> +		/* 3:parsed by ucode, means no reorder needed */
>> +		if (reorder_cmd[0] != 3)
>> +			curr_slice->ref_pic_list_reordering_flag[0] = 1;
>> +		else
>> +			curr_slice->ref_pic_list_reordering_flag[0] = 0;
>> +
>> +		get_modification_cmd(reorder_cmd, curr_slice, 0);
>> +	}
>> +
>> +	if (curr_slice->slice_type == B_SLICE) {
>> +		reorder_cmd = &h264_ctx->dpb_param.mmco.l1_reorder_cmd[0];
>> +		/* 3:parsed by ucode, means no reorder needed */
>> +		if (reorder_cmd[0] != 3)
>> +			curr_slice->ref_pic_list_reordering_flag[1] = 1;
>> +		else
>> +			curr_slice->ref_pic_list_reordering_flag[1] = 0;
>> +
>> +		get_modification_cmd(reorder_cmd, curr_slice, 1);
>> +	}
>> +
>> +	if (curr_slice->slice_type != I_SLICE &&
>> +	    curr_slice->slice_type != SI_SLICE &&
>> +	    curr_slice->ref_pic_list_reordering_flag[0] != 0) {
>> +		copy_ref_list(h264_ctx, 0);
>> +		reorder_pics(h264_ctx, curr_slice, 0);
>> +	}
>> +
>> +	if (curr_slice->slice_type == B_SLICE &&
>> +	    curr_slice->ref_pic_list_reordering_flag[1] != 0) {
>> +		copy_ref_list(h264_ctx, 1);
>> +		reorder_pics(h264_ctx, curr_slice, 1);
>> +	}
>> +}
>> +
>> +static void h264_config_ref_lists(struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)ctx->codec_priv;
>> +	struct vdec_h264_stateless_ctrl_ref *ctrls = &h264_ctx->ctrl_ref;
>> +	struct v4l2_ctrl_h264_decode_params *decode =
>> +	    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
>> +	struct v4l2_ctrl_h264_sps *sps =
>> +	    (struct v4l2_ctrl_h264_sps *)ctrls->sps;
>> +	const struct v4l2_h264_dpb_entry *dpb = decode->dpb;
>> +	struct v4l2_h264_reflist_builder builder;
>> +	struct v4l2_h264_reference v4l2_p0_reflist[V4L2_H264_REF_LIST_LEN];
>> +	struct v4l2_h264_reference v4l2_b0_reflist[V4L2_H264_REF_LIST_LEN];
>> +	struct v4l2_h264_reference v4l2_b1_reflist[V4L2_H264_REF_LIST_LEN];
>> +	struct slice *curr_slice = &h264_ctx->mslice;
>> +
>> +	if (decode->flags == V4L2_H264_DECODE_PARAM_FLAG_IDR_PIC)
>> +		return;
>> +
>> +	v4l2_h264_init_reflist_builder(&builder, decode, sps, dpb);
>> +	dev_dbg(&ctx->dev->plat_dev->dev, "%s num_valid = %d", __func__,
>> +		builder.num_valid);
>> +
>> +	if (curr_slice->slice_type == P_SLICE &&
>> +	    (decode->flags & V4L2_H264_DECODE_PARAM_FLAG_PFRAME)) {
>> +		v4l2_h264_build_p_ref_list(&builder, v4l2_p0_reflist);
>> +		config_p_reflist(h264_ctx, v4l2_p0_reflist, builder.num_valid);
>> +	} else if (curr_slice->slice_type == B_SLICE &&
>> +		  (decode->flags & V4L2_H264_DECODE_PARAM_FLAG_BFRAME)) {
>> +		v4l2_h264_build_b_ref_lists(&builder, v4l2_b0_reflist, v4l2_b1_reflist);
>> +		config_b_reflist(h264_ctx, v4l2_b0_reflist, v4l2_b1_reflist,
>> +				 builder.num_valid);
>> +	}
>> +}
>> +
>> +static int allocate_canvas_pos(struct aml_h264_ctx *h264_ctx, int poc)
>> +{
>> +	int i;
>> +	int ret = -1;
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +
>> +	for (i = 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
>> +		if (((h264_ctx->canvas_pos_map >> i) & 0x1) == 0) {
>> +			h264_ctx->canvas_pos_map |= (1 << i);
>> +			h264_ctx->ref_canvas[i].poc = poc;
>> +			h264_ctx->ref_canvas[i].canvas_pos = i;
>> +			ret = i;
>> +
>> +			dev_dbg(&ctx->dev->plat_dev->dev,
>> +				"%s i %d pos_poc %d\n", __func__, i,
>> +				h264_ctx->ref_canvas[i].poc);
>> +			break;
>> +		}
>> +	}
>> +
>> +	return ret;
>> +}
>> +
>> +static void release_canvas_pos(struct aml_h264_ctx *h264_ctx, int index)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +
>> +	if (index >= 0) {
>> +		if (index > V4L2_H264_NUM_DPB_ENTRIES) {
>> +			dev_dbg(&ctx->dev->plat_dev->dev,
>> +				"%s error, index %d is bigger than buf count %d\n",
>> +				__func__, index, h264_ctx->max_num_ref_frames);
>> +		} else {
>> +			if (((h264_ctx->canvas_pos_map >> index) & 0x1) ==
>> +			    0x1) {
>> +				h264_ctx->canvas_pos_map &= (~(1 << index));
>> +				dev_dbg(&ctx->dev->plat_dev->dev,
>> +					"%s canvas_pos index %d released poc %d, canvas_pos_map 0x%x\n",
>> +					__func__, index, h264_ctx->ref_canvas[index].poc,
>> +					h264_ctx->canvas_pos_map);
>> +				h264_ctx->ref_canvas[index].poc = INVALID_POC;
>> +				h264_ctx->ref_canvas[index].canvas_pos = -1;
>> +			}
>> +		}
>> +	}
>> +}
>> +
>> +static int get_canvas_pos_by_poc(struct aml_h264_ctx *h264_ctx, int poc)
>> +{
>> +	int i;
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	int ret_pos = -1;
>> +
>> +	for (i = 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
>> +		if (((h264_ctx->canvas_pos_map >> i) & 0x1) &&
>> +		    h264_ctx->ref_canvas[i].poc == poc) {
>> +			ret_pos = h264_ctx->ref_canvas[i].canvas_pos;
>> +			dev_dbg(&ctx->dev->plat_dev->dev, "%s canvas_pos %d\n",
>> +				__func__, ret_pos);
>> +			return ret_pos;
>> +		}
>> +	}
>> +
>> +	dev_dbg(&ctx->dev->plat_dev->dev,
>> +		"%s error, no find canvas pos %d, poc %d\n", __func__, ret_pos, poc);
>> +
>> +	return ret_pos;
>> +}
>> +
>> +static void clear_unused_col_buf(struct aml_h264_ctx *h264_ctx,
>> +				 struct v4l2_ctrl_h264_decode_params *decode)
>> +{
>> +	int i, col_poc;
>> +
>> +	/* flush all col buffers when IDR */
>> +	if (decode->flags & V4L2_H264_DECODE_PARAM_FLAG_IDR_PIC) {
>> +		/* 32 : max index of co-locate buffer */
>> +		for (i = 0; i < 32; i++)
>> +			release_colocate_buf(h264_ctx, i);
>> +		for (i = 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++)
>> +			release_canvas_pos(h264_ctx, i);
>> +		return;
>> +	}
>> +
>> +	for (i = 0; i < h264_ctx->colocated_buf_num; i++) {
>> +		if (!((h264_ctx->colocated_buf_map >> i) & 0x1))
>> +			continue;
>> +		col_poc = h264_ctx->colocated_buf_poc[i];
>> +		if (poc_is_in_dpb(col_poc, decode->dpb) != 1)
>> +			release_colocate_buf(h264_ctx, i);
>> +	}
>> +
>> +	for (i = 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
>> +		if (!((h264_ctx->canvas_pos_map >> i) & 0x1))
>> +			continue;
>> +		col_poc = h264_ctx->ref_canvas[i].poc;
>> +		if (poc_is_in_dpb(col_poc, decode->dpb) != 1)
>> +			release_canvas_pos(h264_ctx, i);
>> +	}
>> +}
>> +
>> +static int h264_config_ref_spec(struct aml_h264_ctx *h264_ctx,
>> +				struct aml_vdec_ctx *ctx, struct vb2_queue *vq,
>> +				struct h264_decode_buf_spec *buf_spec)
>> +{
>> +	struct v4l2_h264_dpb_entry *dpb = buf_spec->dpb;
>> +	struct vb2_buffer *vb;
>> +
>> +	if (!dpb || !(dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE)) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev,
>> +			"reference entry without active DPB picture\n");
>> +		return -1;
>> +	}
>> +
>> +	buf_spec->canvas_pos =
>> +	    get_canvas_pos_by_poc(h264_ctx, dpb->top_field_order_cnt);
>> +	if (buf_spec->canvas_pos < 0) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev,
>> +			"canvas_pos %d error\n", buf_spec->canvas_pos);
>> +		buf_spec->valid = 0;
>> +		return -1;
>> +	}
>> +
>> +	vb = vb2_find_buffer(vq, dpb->reference_ts);
>> +	if (!vb) {
>> +		dev_dbg(&ctx->dev->plat_dev->dev,
>> +			"ref pic for ts %llu lost\n", dpb->reference_ts);
>> +		buf_spec->valid = 0;
>> +		return -1;
>> +	}
>> +
>> +	buf_spec->y_dma_addr = vb2_dma_contig_plane_dma_addr(vb, 0);
>> +	if (ctx->pix_fmt[AML_FMT_DST].num_planes > 1)
>> +		buf_spec->c_dma_addr = vb2_dma_contig_plane_dma_addr(vb, 1);
>> +	else
>> +		buf_spec->c_dma_addr =
>> +		    buf_spec->y_dma_addr + ctx->pic_info.fb_size[0];
>> +
>> +	dev_dbg(&ctx->dev->plat_dev->dev,
>> +		"config canvas for poc %d canvas %d y_dma_addr %pad c_dma_addr %pad\n",
>> +		dpb->top_field_order_cnt, buf_spec->canvas_pos,
>> +		&buf_spec->y_dma_addr, &buf_spec->c_dma_addr);
>> +	buf_spec->valid = 1;
>> +
>> +	return 0;
>> +}
>> +
>> +static int h264_config_decode_spec(struct aml_vdec_hw *hw, struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)hw->curr_ctx;
>> +	struct vdec_h264_stateless_ctrl_ref *ctrls = &h264_ctx->ctrl_ref;
>> +	struct v4l2_ctrl_h264_decode_params *decode =
>> +	    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
>> +	struct vb2_buffer *vb;
>> +	struct vb2_v4l2_buffer *vb2_v4l2;
>> +	struct vb2_queue *vq;
>> +	int i;
>> +
>> +	clear_unused_col_buf(h264_ctx, decode);
>> +
>> +	vb2_v4l2 = v4l2_m2m_next_dst_buf(ctx->m2m_ctx);
>> +	if (!vb2_v4l2) {
>> +		dev_err(&ctx->dev->plat_dev->dev,
>> +			"no capture buffer available for current frame\n");
>> +		return -1;
>> +	}
>> +	vb = &vb2_v4l2->vb2_buf;
>> +
>> +	h264_ctx->curr_spec.y_dma_addr = vb2_dma_contig_plane_dma_addr(vb, 0);
>> +	if (ctx->pix_fmt[AML_FMT_DST].num_planes > 1)
>> +		h264_ctx->curr_spec.c_dma_addr =
>> +		    vb2_dma_contig_plane_dma_addr(vb, 1);
>> +	else
>> +		h264_ctx->curr_spec.c_dma_addr =
>> +		    h264_ctx->curr_spec.y_dma_addr + ctx->pic_info.fb_size[0];
>> +	h264_ctx->curr_spec.canvas_pos =
>> +	    allocate_canvas_pos(h264_ctx, decode->top_field_order_cnt);
>> +	if (h264_ctx->curr_spec.canvas_pos < 0) {
>> +		dev_err(&ctx->dev->plat_dev->dev, "curr_spec.canvas error\n");
>> +		return -1;
>> +	}
>> +
>> +	if (decode->nal_ref_idc)
>> +		h264_ctx->curr_spec.col_buf_index =
>> +		    allocate_colocate_buf(h264_ctx,
>> +					  decode->top_field_order_cnt);
>> +	else
>> +		h264_ctx->curr_spec.col_buf_index = -1;
>> +	h264_ctx->curr_spec.poc = decode->top_field_order_cnt;
>> +
>> +	h264_config_ref_lists(ctx);
>> +
>> +	vq = v4l2_m2m_get_vq(ctx->m2m_ctx, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
>> +
>> +	/*
>> +	 * Iterate the reference lists entry by entry rather than by DPB
>> +	 * slot: the same DPB entry may appear multiple times in a list and
>> +	 * every occurrence must be programmed with fresh DMA addresses.
>> +	 */
>> +	for (i = 0; i < h264_ctx->list_size[0]; i++) {
>> +		if (h264_config_ref_spec(h264_ctx, ctx, vq,
>> +					 &h264_ctx->ref_list0[i]))
>> +			continue;
>> +	}
>> +
>> +	for (i = 0; i < h264_ctx->list_size[1]; i++) {
>> +		if (h264_config_ref_spec(h264_ctx, ctx, vq,
>> +					 &h264_ctx->ref_list1[i]))
>> +			continue;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static int get_poc_by_canvas_pos(struct aml_h264_ctx *h264_ctx, int canvas_pos)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < (V4L2_H264_NUM_DPB_ENTRIES + 1); i++) {
>> +		if (((h264_ctx->canvas_pos_map >> i) & 0x1) &&
>> +		    h264_ctx->ref_canvas[i].canvas_pos == canvas_pos)
>> +			return h264_ctx->ref_canvas[i].poc;
>> +	}
>> +	return -1;
>> +}
>> +
>> +static struct v4l2_h264_dpb_entry *get_dpb_by_poc(struct v4l2_ctrl_h264_decode_params *decode,
>> +						  int poc)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < V4L2_H264_NUM_DPB_ENTRIES; i++) {
>> +		if (decode->dpb[i].top_field_order_cnt == poc)
>> +			return &decode->dpb[i];
>> +	}
>> +	return NULL;
>> +}
>> +
>> +static int h264_config_decode_buf(struct aml_vdec_hw *hw,
>> +				  struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)hw->curr_ctx;
>> +	struct vdec_h264_stateless_ctrl_ref *ctrls = &h264_ctx->ctrl_ref;
>> +	struct v4l2_ctrl_h264_decode_params *decode =
>> +	    (struct v4l2_ctrl_h264_decode_params *)ctrls->decode;
>> +	unsigned int canvas_adr;
>> +	unsigned int ref_cfg;
>> +	unsigned int ref_cfg_once = 0;
>> +	struct slice *curr_slice = &h264_ctx->mslice;
>> +	unsigned int type_cfg = 0x3;	/* 0x3: frame type */
>> +	unsigned int colocate_adr_offset = 0;
>> +	unsigned int colocate_wr_adr;
>> +	unsigned int info0;
>> +	unsigned int info1;
>> +	unsigned int info2;
>> +	int i, j;
>> +	int h264_buffer_info_data_write_count = 0;
>> +	u8 canvas_pos;
>> +	u8 use_mode_8x8_flag;
>> +	u32 reg_val;
>> +
>> +	regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC_IDX_RESET, 0);
>> +	regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC, decode->top_field_order_cnt);
>> +	regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC, decode->top_field_order_cnt);
>> +	regmap_write(hw->map[DOS_BUS], H264_CURRENT_POC, decode->bottom_field_order_cnt);
>> +	regmap_write(hw->map[DOS_BUS], CURR_CANVAS_CTRL, h264_ctx->curr_spec.canvas_pos << 24);
>> +	regmap_read(hw->map[DOS_BUS], CURR_CANVAS_CTRL, &canvas_adr);
>> +	canvas_adr &= 0xffffff;
>> +	dev_dbg(hw->dev, "canvas_pos = %d canvas_adr 0x%x\n",
>> +		h264_ctx->curr_spec.canvas_pos, canvas_adr);
>> +
>> +	regmap_write(hw->map[DOS_BUS], REC_CANVAS_ADDR, canvas_adr);
>> +	regmap_write(hw->map[DOS_BUS], DBKR_CANVAS_ADDR, canvas_adr);
>> +	regmap_write(hw->map[DOS_BUS], DBKW_CANVAS_ADDR, canvas_adr);
>> +
>> +	regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_INDEX, 16);
>> +
>> +	for (j = 0; j < (V4L2_H264_NUM_DPB_ENTRIES + 1); j++) {
>> +		int poc;
>> +		struct v4l2_h264_dpb_entry *dpb = NULL;
>> +
>> +		info0 = 0;
>> +		info1 = 0;
>> +		info2 = 0;
>> +
>> +		poc = get_poc_by_canvas_pos(h264_ctx, j);
>> +		if (poc == decode->top_field_order_cnt) {
>> +			info0 = 0xf480 | 0xf;
>> +			info1 = decode->top_field_order_cnt;
>> +			info2 = decode->bottom_field_order_cnt;
>> +			if (decode->bottom_field_order_cnt <
>> +			    decode->top_field_order_cnt)
>> +				info0 |= 0x100;
>> +		} else {
>> +			dpb = get_dpb_by_poc(decode, poc);
>> +			if (dpb && (dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE)) {
>> +				info0 = 0xf480;
>> +				if (dpb->bottom_field_order_cnt <
>> +				    dpb->top_field_order_cnt)
>> +					info0 |= 0x100;
>> +				info1 = dpb->top_field_order_cnt;
>> +				info2 = dpb->bottom_field_order_cnt;
>> +				if (dpb->flags &
>> +				    V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM)
>> +					info0 |= ((1 << 5) | (1 << 4));
>> +			}
>> +		}
>> +
>> +		regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, info0);
>> +		regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, info1);
>> +		regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, info2);
>> +	}
>> +
>> +	regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_INDEX, 0);
>> +	/* when frame width <= 256, Disable DDR_BYTE64_CACHE */
>> +	if (ctx->pic_info.coded_width <= 256) {
>> +		regmap_update_bits(hw->map[DOS_BUS], IQIDCT_CONTROL, (1 << 16), (1 << 16));
>> +		regmap_write(hw->map[DOS_BUS], DCAC_DDR_BYTE64_CTL,
>> +			     (read_dos_reg(hw, DCAC_DDR_BYTE64_CTL) & (~0xf)) | 0xa);
>> +	} else {
>> +		regmap_update_bits(hw->map[DOS_BUS], IQIDCT_CONTROL, (1 << 16), 0);
>> +		regmap_write(hw->map[DOS_BUS], DCAC_DDR_BYTE64_CTL,
>> +			     (read_dos_reg(hw, DCAC_DDR_BYTE64_CTL) & (~0xf)));
>> +	}
>> +
>> +	ref_cfg = 0;
>> +	j = 0;
>> +
>> +	for (i = 0; i < h264_ctx->list_size[0]; i++) {
>> +		if (!h264_ctx->ref_list0[i].valid)
>> +			continue;
>> +		canvas_pos = h264_ctx->ref_list0[i].canvas_pos;
>> +		/* bit 0:3 canvas_pos bit 5:6 frame struct cfg */
>> +		ref_cfg_once = (canvas_pos & 0x1f) | (type_cfg << 5);
>> +		ref_cfg <<= 8;
>> +		ref_cfg |= ref_cfg_once;
>> +		j++;
>> +
>> +		if (j == 4) {
>> +			regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA,
>> +				     ref_cfg);
>> +			dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n",
>> +				ref_cfg);
>> +			h264_buffer_info_data_write_count++;
>> +			j = 0;
>> +		}
>> +	}
>> +
>> +	if (j != 0) {
>> +		while (j != 4) {
>> +			ref_cfg <<= 8;
>> +			ref_cfg |= ref_cfg_once;
>> +			j++;
>> +		}
>> +		regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
>> +		dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
>> +		h264_buffer_info_data_write_count++;
>> +	}
>> +	ref_cfg = (ref_cfg_once << 24) | (ref_cfg_once << 16) |
>> +	    (ref_cfg_once << 8) | ref_cfg_once;
>> +	for (j = h264_buffer_info_data_write_count; j < 8; j++) {
>> +		dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
>> +		regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
>> +	}
>> +
>> +	regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_INDEX, 8);
>> +	j = 0;
>> +	ref_cfg = 0;
>> +
>> +	for (i = 0; i < h264_ctx->list_size[1]; i++) {
>> +		if (!h264_ctx->ref_list1[i].valid)
>> +			continue;
>> +		canvas_pos = h264_ctx->ref_list1[i].canvas_pos;
>> +		ref_cfg_once = (canvas_pos & 0x1f) | (type_cfg << 5);
>> +		ref_cfg <<= 8;
>> +		ref_cfg |= ref_cfg_once;
>> +		j++;
>> +
>> +		if (j == 4) {
>> +			regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
>> +			dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
>> +			j = 0;
>> +		}
>> +	}
>> +
>> +	if (j != 0) {
>> +		while (j != 4) {
>> +			ref_cfg <<= 8;
>> +			ref_cfg |= ref_cfg_once;
>> +			j++;
>> +		}
>> +		dev_dbg(hw->dev, "H264_BUFFER_INFO_DATA: %x\n", ref_cfg);
>> +		regmap_write(hw->map[DOS_BUS], H264_BUFFER_INFO_DATA, ref_cfg);
>> +	}
>> +
>> +	if (get_flag(ctrls->sps->flags, V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY) &&
>> +	    get_flag(ctrls->sps->flags, V4L2_H264_SPS_FLAG_DIRECT_8X8_INFERENCE))
>> +		use_mode_8x8_flag = 1;
>> +	else
>> +		use_mode_8x8_flag = 0;
>> +
>> +	read_poll_timeout(read_dos_reg, reg_val,
>> +			  !(reg_val & 0x800),
>> +			  10, 0, true, hw, H264_CO_MB_RW_CTL);
>> +
>> +	/* col buf for curr frame */
>> +	colocate_adr_offset = COL_SIZE_FOR_ONE_MB;
>> +	if (use_mode_8x8_flag)
>> +		colocate_adr_offset >>= 2;
>> +	colocate_adr_offset *= curr_slice->first_mb_in_slice;
>> +
>> +	if (h264_ctx->curr_spec.col_buf_index >= 0 &&
>> +	    h264_ctx->curr_spec.col_buf_index < h264_ctx->colocated_buf_num) {
>> +	    /* collated_cma_addr is limited to 32bit by flag GFP_DMA32 when allocated */
>> +		colocate_wr_adr = (unsigned int)h264_ctx->collated_cma_addr +
>> +		    ((h264_ctx->one_col_buf_size *
>> +		      h264_ctx->curr_spec.col_buf_index) >> (use_mode_8x8_flag ? 2 : 0));
>> +		if (colocate_adr_offset > h264_ctx->one_col_buf_size ||
>> +		    colocate_wr_adr + h264_ctx->one_col_buf_size >
>> +		    (unsigned int)h264_ctx->collated_cma_addr_end) {
>> +			dev_err(hw->dev,
>> +				"Error, colocate buf is not enough, index is %d\n",
>> +				h264_ctx->curr_spec.col_buf_index);
>> +			return -1;
>> +		}
>> +		regmap_write(hw->map[DOS_BUS], H264_CO_MB_WR_ADDR,
>> +			     (colocate_wr_adr + colocate_adr_offset));
>> +		dev_dbg(hw->dev, "col buffer addr = 0x%x col_buf_index %d\n",
>> +			(colocate_wr_adr + colocate_adr_offset),
>> +			h264_ctx->curr_spec.col_buf_index);
>> +	} else {
>> +		regmap_write(hw->map[DOS_BUS], H264_CO_MB_WR_ADDR, 0xffffffff);
>> +		dev_dbg(hw->dev, "col buffer addr = 0xffffffff\n");
>> +	}
>> +
>> +	if (h264_ctx->list_size[1] > 0) {
>> +		struct h264_decode_buf_spec *colocate_pic =
>> +		    &h264_ctx->ref_list1[0];
>> +		struct h264_decode_buf_spec *curr_pic = &h264_ctx->curr_spec;
>> +		int l10_structure = 2;	/* for pic struct == FRAME, default to 2 */
>> +		int cur_colocate_ref_type;
>> +		unsigned int colocate_rd_adr;
>> +		unsigned int colocate_rd_adr_offset = 0;
>> +		unsigned int val;
>> +
>> +		cur_colocate_ref_type =
>> +		    (abs(curr_pic->poc - colocate_pic->dpb->top_field_order_cnt) <
>> +		     abs(curr_pic->poc - colocate_pic->dpb->bottom_field_order_cnt)) ? 0 : 1;
>> +		colocate_rd_adr_offset = COL_SIZE_FOR_ONE_MB;
>> +		if (use_mode_8x8_flag)
>> +			colocate_rd_adr_offset >>= 2;
>> +
>> +		colocate_rd_adr_offset *= curr_slice->first_mb_in_slice;
>> +		if (colocate_pic->col_buf_index >= 0 &&
>> +		    colocate_pic->col_buf_index < h264_ctx->colocated_buf_num) {
>> +		    /* collated_cma_addr is limited to 32bit by flag GFP_DMA32 when allocated */
>> +			colocate_rd_adr = (unsigned int)h264_ctx->collated_cma_addr +
>> +			    ((h264_ctx->one_col_buf_size *
>> +			      colocate_pic->col_buf_index) >> (use_mode_8x8_flag
>> +							       ? 2 : 0));
>> +			if (colocate_rd_adr_offset > h264_ctx->one_col_buf_size ||
>> +			    colocate_rd_adr + h264_ctx->one_col_buf_size >
>> +			    (unsigned int)h264_ctx->collated_cma_addr_end) {
>> +				dev_err(hw->dev,
>> +					"Error, colocate rd buf is not enough, index is %d\n",
>> +					colocate_pic->col_buf_index);
>> +				return -1;
>> +			}
>> +			val  = ((colocate_rd_adr_offset + colocate_rd_adr) >> 3) |
>> +				(cur_colocate_ref_type << 29) |
>> +				(l10_structure << 30);
>> +			regmap_write(hw->map[DOS_BUS], H264_CO_MB_RD_ADDR, val);
>> +		} else {
>> +			dev_err
>> +			    (hw->dev,
>> +			     "Error, reference pic has no colocated buf poc %d\n",
>> +			     curr_pic->poc);
>> +			return -1;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static int get_canvas_index(struct aml_vdec_hw *hw, struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)hw->curr_ctx;
>> +	int i, ret;
>> +	struct h264_decode_buf_spec *buf;
>> +
>> +	ret = config_decode_canvas(hw, &h264_ctx->curr_spec,
>> +				   h264_ctx->mb_width, h264_ctx->mb_height);
>> +	if (ret)
>> +		return ret;
>> +
>> +	if (h264_ctx->list_size[0] > 0) {
>> +		for (i = 0; i < h264_ctx->list_size[0]; i++) {
>> +			buf = &h264_ctx->ref_list0[i];
>> +			ret = config_decode_canvas(hw, buf, h264_ctx->mb_width,
>> +						   h264_ctx->mb_height);
>> +			if (ret) {
>> +				buf->valid = 0;
>> +				continue;
>> +			}
>> +		}
>> +	}
>> +
>> +	if (h264_ctx->list_size[1] > 0) {
>> +		for (i = 0; i < h264_ctx->list_size[1]; i++) {
>> +			buf = &h264_ctx->ref_list1[i];
>> +			ret = config_decode_canvas(hw, buf, h264_ctx->mb_width,
>> +						   h264_ctx->mb_height);
>> +			if (ret) {
>> +				buf->valid = 0;
>> +				continue;
>> +			}
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static void release_canvas_index(struct aml_vdec_hw *hw,
>> +				 struct h264_decode_buf_spec *buf)
>> +{
>> +	if (!buf->canvas_allocated)
>> +		return;
>> +
>> +	dev_dbg(hw->dev, "free y_canvas %d uv_canvas %d\n",
>> +		buf->y_canvas_index, buf->u_canvas_index);
>> +	meson_canvas_free(hw->canvas, buf->y_canvas_index);
>> +	meson_canvas_free(hw->canvas, buf->u_canvas_index);
>> +	buf->canvas_allocated = 0;
>> +}
>> +
>> +static void h264_release_decode_spec(struct aml_vdec_hw *hw, struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)hw->curr_ctx;
>> +	int i;
>> +	struct h264_decode_buf_spec *buf;
>> +
>> +	release_canvas_index(hw, &h264_ctx->curr_spec);
>> +	if (h264_ctx->list_size[0] > 0) {
>> +		for (i = 0; i < h264_ctx->list_size[0]; i++) {
>> +			buf = &h264_ctx->ref_list0[i];
>> +			buf->valid = 0;
>> +			if (buf->used) {
>> +				buf->dpb = NULL;
>> +				release_canvas_index(hw, buf);
>> +				buf->used = 0;
>> +			}
>> +		}
>> +		h264_ctx->list_size[0] = 0;
>> +	}
>> +
>> +	if (h264_ctx->list_size[1] > 0) {
>> +		for (i = 0; i < h264_ctx->list_size[1]; i++) {
>> +			buf = &h264_ctx->ref_list1[i];
>> +			buf->valid = 0;
>> +			if (buf->used) {
>> +				buf->dpb = NULL;
>> +				release_canvas_index(hw, buf);
>> +				buf->used = 0;
>> +			}
>> +		}
>> +		h264_ctx->list_size[1] = 0;
>> +	}
>> +}
>> +
>> +static void save_reg_status(struct aml_h264_ctx *h264_ctx)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	struct aml_vdec_hw *hw = vdec_get_hw(ctx->dev);
>> +
>> +	regmap_read(hw->map[DOS_BUS], IQIDCT_CONTROL, &h264_ctx->reg_iqidct_control);
>> +	h264_ctx->reg_iqidct_control_init_flag = 1;
>> +	regmap_read(hw->map[DOS_BUS], VCOP_CTRL_REG, &h264_ctx->reg_vcop_ctrl_reg);
>> +	regmap_read(hw->map[DOS_BUS], RV_AI_MB_COUNT, &h264_ctx->reg_rv_ai_mb_count);
>> +	regmap_read(hw->map[DOS_BUS], VLD_DECODE_CONTROL, &h264_ctx->vld_dec_control);
>> +}
>> +
>> +static void h264_get_slice_params(struct aml_h264_ctx *h264_ctx)
>> +{
>> +	struct slice *curr_slice = &h264_ctx->mslice;
>> +
>> +	memset(curr_slice, 0, sizeof(struct slice));
>> +	/* parsed by ucode */
>> +	switch (h264_ctx->dpb_param.l.data[SLICE_TYPE]) {
>> +	case I_Slice:
>> +		curr_slice->slice_type = I_SLICE;
>> +		break;
>> +	case P_Slice:
>> +		curr_slice->slice_type = P_SLICE;
>> +		break;
>> +	case B_Slice:
>> +		curr_slice->slice_type = B_SLICE;
>> +		break;
>> +	default:
>> +		curr_slice->slice_type = MAX_SLICE_TYPES;
>> +		break;
>> +	}
>> +
>> +	curr_slice->first_mb_in_slice =
>> +	    h264_ctx->dpb_param.l.data[FIRST_MB_IN_SLICE];
>> +	curr_slice->num_ref_idx_l0 =
>> +	    h264_ctx->dpb_param.dpb.num_ref_idx_l0_active_minus1 + 1;
>> +	curr_slice->num_ref_idx_l1 =
>> +	    h264_ctx->dpb_param.dpb.num_ref_idx_l1_active_minus1 + 1;
>> +	curr_slice->frame_num = h264_ctx->ctrl_ref.decode->frame_num;
>> +}
>> +
>> +static inline void error_handle_threaded_isr(struct aml_vdec_ctx *ctx,
>> +					     struct aml_vdec_hw *hw,
>> +					     bool buf_allocated)
>> +{
>> +	if (buf_allocated)
>> +		h264_release_decode_spec(hw, ctx);
>> +
>> +	ctx->int_cond = 1;
>> +	ctx->curr_frm_err_flag = 1;
>> +	aml_stop_vdec_hw(hw);
>> +	wake_up_interruptible(&ctx->queue);
>> +}
>> +
>> +static irqreturn_t h264_isr(int irq, void *priv)
>> +{
>> +	struct aml_vdec_dev *dev = (struct aml_vdec_dev *)priv;
>> +
>> +	regmap_write(dev->dec_hw->map[DOS_BUS], VDEC_ASSIST_MBOX1_CLR_REG, 1);
>> +
>> +	return IRQ_WAKE_THREAD;
>> +}
>> +
>> +static irqreturn_t h264_threaded_isr_func(int irq, void *priv)
>> +{
>> +	u32 dec_status;
>> +	struct aml_vdec_dev *dev = (struct aml_vdec_dev *)priv;
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)dev->dec_hw->curr_ctx;
>> +	struct aml_vdec_ctx *ctx = (struct aml_vdec_ctx *)h264_ctx->v4l2_ctx;
>> +	struct aml_vdec_hw *hw = vdec_get_hw(dev);
>> +	unsigned short *p = (unsigned short *)h264_ctx->lmem_addr;
>> +	int i, ii;
>> +
>> +	regmap_read(hw->map[DOS_BUS], DPB_STATUS_REG, &dec_status);
>> +	h264_ctx->dec_status = dec_status;
>> +	dev_dbg
>> +	    (&dev->plat_dev->dev,
>> +	     "%s, dec_status 0x%x VIFF_BIT_CNT 0x%x MBY_MBX 0x%x VLD_SHIFT_STATUS 0x%x\n",
>> +	     __func__, dec_status, read_dos_reg(hw, VIFF_BIT_CNT),
>> +	     read_dos_reg(hw, MBY_MBX), read_dos_reg(hw, VLD_SHIFT_STATUS));
>> +
>> +	regmap_read(hw->map[DOS_BUS], AV_SCRATCH_F, &h264_ctx->save_avscratch_f);
>> +
>> +	switch (dec_status) {
>> +	case H264_SLICE_HEADER_DONE:
>> +		for (i = 0; i < 0x400; i += 4)
>> +			for (ii = 0; ii < 4; ii++)
>> +				h264_ctx->dpb_param.l.data[i + ii] = p[i + 3 - ii];
>> +		save_reg_status(h264_ctx);
>> +		h264_get_slice_params(h264_ctx);
>> +		if (h264_ctx->mslice.first_mb_in_slice != 0)
>> +			h264_release_decode_spec(hw, ctx);
>> +
>> +		if (h264_config_decode_spec(hw, ctx) < 0) {
>> +			error_handle_threaded_isr(ctx, hw, false);
>> +			goto irq_handled;
>> +		}
>> +
>> +		h264_reorder_reflists(h264_ctx);
>> +		if (get_canvas_index(hw, ctx) < 0) {
>> +			error_handle_threaded_isr(ctx, hw, true);
>> +			goto irq_handled;
>> +		}
>> +
>> +		if (h264_config_decode_buf(hw, ctx) < 0) {
>> +			error_handle_threaded_isr(ctx, hw, true);
>> +			goto irq_handled;
>> +		}
>> +		if (h264_ctx->new_pic_flag == 1) {
>> +			regmap_write(hw->map[DOS_BUS], DPB_STATUS_REG, H264_ACTION_DECODE_NEWPIC);
>> +			dev_dbg(&dev->plat_dev->dev, "action decode new pic\n");
>> +			h264_ctx->new_pic_flag = 0;
>> +		} else {
>> +			regmap_write(hw->map[DOS_BUS], DPB_STATUS_REG, H264_ACTION_DECODE_SLICE);
>> +			dev_dbg(&dev->plat_dev->dev, "action decode new slice\n");
>> +		}
>> +		break;
>> +	case H264_SLICE_DATA_DONE:
>> +		h264_release_decode_spec(hw, ctx);
>> +		h264_ctx->decode_pic_count++;
>> +		ctx->int_cond = 1;
>> +		aml_stop_vdec_hw(hw);
>> +		wake_up_interruptible(&ctx->queue);
>> +		break;
>> +	default:
>> +		error_handle_threaded_isr(ctx, hw, true);
>> +		break;
>> +	}
>> +irq_handled:
>> +	return IRQ_HANDLED;
>> +}
>> +
>> +static int h264_restore_hw_ctx(struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)ctx->codec_priv;
>> +	struct aml_vdec_hw *hw = vdec_get_hw(ctx->dev);
>> +
>> +	regmap_write(hw->map[DOS_BUS], POWER_CTL_VLD,
>> +		     (read_dos_reg(hw, POWER_CTL_VLD) | (0 << 10) | (1 << 9) | (1 << 6)));
>> +
>> +	regmap_write(hw->map[DOS_BUS], PSCALE_CTRL, 0);
>> +
>> +	/* clear mailbox interrupt */
>> +	regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_MBOX1_CLR_REG, 1);
>> +
>> +	/* enable mailbox interrupt */
>> +	regmap_write(hw->map[DOS_BUS], VDEC_ASSIST_MBOX1_MASK, 1);
>> +
>> +	regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 17), (1 << 17));
>> +	if (ctx->dec_fmt[AML_FMT_DST].fourcc == V4L2_PIX_FMT_NV21 ||
>> +	    ctx->dec_fmt[AML_FMT_DST].fourcc == V4L2_PIX_FMT_NV21M)
>> +		regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL,
>> +				   (1 << 16), (1 << 16));
>> +	else
>> +		regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 16), 0);
>> +
>> +	regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL,
>> +			   (0xbf << 24), (0xbf << 24));
>> +	regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (0xbf << 24), 0);
>> +	regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_CTRL, (1 << 31), 0);
>> +
>> +	regmap_update_bits(hw->map[DOS_BUS], MDEC_PIC_DC_MUX_CTRL, (1 << 31), 0);
>> +	regmap_write(hw->map[DOS_BUS], MDEC_EXTIF_CFG1, 0);
>> +	regmap_write(hw->map[DOS_BUS], MDEC_PIC_DC_THRESH, 0x404038aa);
>> +
>> +	regmap_write(hw->map[DOS_BUS], DPB_STATUS_REG, 0);
>> +
>> +	regmap_write(hw->map[DOS_BUS], LMEM_DUMP_ADR, h264_ctx->lmem_phy_addr);
>> +	regmap_write(hw->map[DOS_BUS], FRAME_COUNTER_REG, h264_ctx->decode_pic_count);
>> +	regmap_write(hw->map[DOS_BUS], AV_SCRATCH_8, h264_ctx->workspace_offset);
>> +
>> +	regmap_write(hw->map[DOS_BUS], AV_SCRATCH_F,
>> +		     ((h264_ctx->save_avscratch_f & 0xffffffc3) | (1 << 4)));
>> +	regmap_update_bits(hw->map[DOS_BUS], AV_SCRATCH_F, (1 << 6), 0);
>> +
>> +	regmap_write(hw->map[DOS_BUS], MDEC_PIC_DC_THRESH, 0x404038aa);
>> +
>> +	if (h264_ctx->reg_iqidct_control_init_flag == 0)
>> +		regmap_write(hw->map[DOS_BUS], IQIDCT_CONTROL, 0x200);
>> +
>> +	if (h264_ctx->reg_iqidct_control)
>> +		regmap_write(hw->map[DOS_BUS], IQIDCT_CONTROL, h264_ctx->reg_iqidct_control);
>> +
>> +	if (h264_ctx->reg_vcop_ctrl_reg)
>> +		regmap_write(hw->map[DOS_BUS], VCOP_CTRL_REG, h264_ctx->reg_vcop_ctrl_reg);
>> +
>> +	if (h264_ctx->vld_dec_control)
>> +		regmap_write(hw->map[DOS_BUS], VLD_DECODE_CONTROL, h264_ctx->vld_dec_control);
>> +
>> +	dev_dbg
>> +	    (hw->dev,
>> +	     "IQIDCT_CONTROL = 0x%x, VCOP_CTRL_REG 0x%x VLD_DECODE_CONTROL 0x%x\n",
>> +	     read_dos_reg(hw, IQIDCT_CONTROL), read_dos_reg(hw, VCOP_CTRL_REG),
>> +	     read_dos_reg(hw, VLD_DECODE_CONTROL));
>> +
>> +	return 0;
>> +}
>> +
>> +static void *aml_h264_get_ctrl(struct v4l2_ctrl_handler *hdl, u32 id)
>> +{
>> +	struct v4l2_ctrl *ctrl;
>> +
>> +	ctrl = v4l2_ctrl_find(hdl, id);
>> +	return ctrl ? ctrl->p_cur.p : NULL;
>> +}
>> +
>> +static int aml_h264_get_stateless_ctrl_ref(struct aml_h264_ctx *h264_ctx)
>> +{
>> +	struct aml_vdec_ctx *ctx = h264_ctx->v4l2_ctx;
>> +	struct vdec_h264_stateless_ctrl_ref *ctrls = &h264_ctx->ctrl_ref;
>> +
>> +	ctrls->sps =
>> +		(struct v4l2_ctrl_h264_sps *)aml_h264_get_ctrl(&ctx->ctrl_handler,
>> +			V4L2_CID_STATELESS_H264_SPS);
>> +	if (WARN_ON(!ctrls->sps))
>> +		return -EINVAL;
>> +
>> +	ctrls->pps =
>> +		(struct v4l2_ctrl_h264_pps *)aml_h264_get_ctrl(&ctx->ctrl_handler,
>> +			V4L2_CID_STATELESS_H264_PPS);
>> +	if (WARN_ON(!ctrls->pps))
>> +		return -EINVAL;
>> +
>> +	ctrls->decode =
>> +		(struct v4l2_ctrl_h264_decode_params *)aml_h264_get_ctrl(&ctx->ctrl_handler,
>> +			V4L2_CID_STATELESS_H264_DECODE_PARAMS);
>> +	if (WARN_ON(!ctrls->decode))
>> +		return -EINVAL;
>> +
>> +	ctrls->scaling =
>> +		(struct v4l2_ctrl_h264_scaling_matrix *)aml_h264_get_ctrl(&ctx->ctrl_handler,
>> +			V4L2_CID_STATELESS_H264_SCALING_MATRIX);
>> +	if (WARN_ON(!ctrls->scaling))
>> +		return -EINVAL;
>> +
>> +	return 0;
>> +}
>> +
>> +int aml_h264_init(void *priv)
>> +{
>> +	struct aml_vdec_ctx *ctx = (struct aml_vdec_ctx *)priv;
>> +	struct aml_vdec_hw *dec_hw;
>> +	struct aml_h264_ctx *h264_ctx;
>> +	int ret = 0;
>> +
>> +	h264_ctx = kzalloc_obj(*h264_ctx, GFP_KERNEL);
>> +	if (!h264_ctx)
>> +		return -ENOMEM;
>> +
>> +	h264_ctx->v4l2_ctx = ctx;
>> +	dec_hw = vdec_get_hw(ctx->dev);
>> +	if (!dec_hw) {
>> +		ret = -1;
>> +		goto err_alloc_lmem;
>> +	}
>> +
>> +	h264_ctx->mc_cpu_loaded = false;
>> +	dec_hw->hw_ops.irq_handler = h264_isr;
>> +	dec_hw->hw_ops.irq_threaded_func = h264_threaded_isr_func;
>> +
>> +	h264_ctx->lmem_addr = dma_alloc_coherent(dec_hw->dev, LMEM_DUMP_SIZE,
>> +						 &h264_ctx->lmem_phy_addr,
>> +						 GFP_KERNEL);
>> +	if (!h264_ctx->lmem_addr) {
>> +		ret = -ENOMEM;
>> +		goto err_alloc_lmem;
>> +	}
>> +
>> +	h264_ctx->cma_alloc_vaddr =
>> +	    dma_alloc_coherent(dec_hw->dev, V_BUF_ADDR_OFFSET,
>> +			       &h264_ctx->cma_alloc_addr, GFP_KERNEL);
>> +	if (!h264_ctx->cma_alloc_vaddr) {
>> +		ret = -ENOMEM;
>> +		goto err_alloc_workspace;
>> +	}
>> +
>> +	h264_ctx->workspace_offset = h264_ctx->cma_alloc_addr + DCAC_READ_MARGIN;
>> +	h264_ctx->workspace_vaddr = h264_ctx->cma_alloc_vaddr + DCAC_READ_MARGIN;
>> +
>> +	ctx->codec_priv = h264_ctx;
>> +	h264_ctx->col_buf_alloc_size = 0;
>> +	h264_ctx->init_flag = 0;
>> +	h264_ctx->new_pic_flag = 0;
>> +	h264_ctx->param_set = 0;
>> +	h264_ctx->reg_iqidct_control_init_flag = 0;
>> +	h264_ctx->decode_pic_count = 0;
>> +
>> +	return 0;
>> +
>> +err_alloc_workspace:
>> +	dma_free_coherent(dec_hw->dev, LMEM_DUMP_SIZE,
>> +			  h264_ctx->lmem_addr, h264_ctx->lmem_phy_addr);
>> +err_alloc_lmem:
>> +	kfree(h264_ctx);
>> +
>> +	return ret;
>> +}
>> +
>> +void aml_h264_exit(void *priv)
>> +{
>> +	struct aml_vdec_ctx *ctx = (struct aml_vdec_ctx *)priv;
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)ctx->codec_priv;
>> +	struct aml_vdec_hw *dec_hw;
>> +
>> +	if (!h264_ctx) {
>> +		dev_info(&ctx->dev->plat_dev->dev,
>> +			 "h264 decoder is already destroyed or not created!\n");
>> +		return;
>> +	}
>> +	dec_hw = vdec_get_hw(ctx->dev);
>> +	h264_ctx->param_set = 0;
>> +
>> +	synchronize_irq(dec_hw->dec_irq);
>> +	mutex_lock(&dec_hw->ctx_mutex);
>> +	if (ctx->dos_clk_en && !dec_hw->init_ctx &&
>> +	    (!dec_hw->curr_ctx || dec_hw->curr_ctx == h264_ctx))
>> +		aml_stop_vdec_hw(dec_hw);
>> +	mutex_unlock(&dec_hw->ctx_mutex);
>> +
>> +	if (h264_ctx->collated_cma_vaddr) {
>> +		dma_free_coherent(dec_hw->dev, h264_ctx->col_buf_alloc_size,
>> +				  h264_ctx->collated_cma_vaddr,
>> +				  h264_ctx->collated_cma_addr);
>> +		h264_ctx->col_buf_alloc_size = 0;
>> +	}
>> +
>> +	if (h264_ctx->mc_cpu_vaddr) {
>> +		dma_free_coherent(dec_hw->dev, MC_TOTAL_SIZE,
>> +				  h264_ctx->mc_cpu_vaddr,
>> +				  h264_ctx->mc_cpu_paddr);
>> +		h264_ctx->mc_cpu_loaded = false;
>> +	}
>> +
>> +	if (h264_ctx->lmem_addr)
>> +		dma_free_coherent(dec_hw->dev, LMEM_DUMP_SIZE,
>> +				  h264_ctx->lmem_addr, h264_ctx->lmem_phy_addr);
>> +
>> +	if (h264_ctx->cma_alloc_vaddr)
>> +		dma_free_coherent(dec_hw->dev, V_BUF_ADDR_OFFSET,
>> +				  h264_ctx->cma_alloc_vaddr,
>> +				  h264_ctx->cma_alloc_addr);
>> +
>> +	kfree(ctx->codec_priv);
>> +	ctx->codec_priv = NULL;
>> +}
>> +
>> +static void config_decode_mode(struct aml_vdec_ctx *ctx)
>> +{
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)ctx->codec_priv;
>> +	struct aml_vdec_hw *hw = vdec_get_hw(ctx->dev);
>> +
>> +	regmap_write(hw->map[DOS_BUS], H264_DECODE_MODE, 0x1);	/*decode mode framebase */
>> +	regmap_write(hw->map[DOS_BUS], HEAD_PADDING_REG, 0);
>> +	regmap_write(hw->map[DOS_BUS], H264_DECODE_SEQINFO, h264_ctx->seq_info);
>> +	regmap_write(hw->map[DOS_BUS], INIT_FLAG_REG, 1);
>> +}
>> +
>> +int aml_h264_dec_run(void *priv)
>> +{
>> +	struct aml_vdec_ctx *ctx = (struct aml_vdec_ctx *)priv;
>> +	struct aml_h264_ctx *h264_ctx = (struct aml_h264_ctx *)ctx->codec_priv;
>> +	struct aml_vdec_hw *dec_hw = vdec_get_hw(ctx->dev);
>> +	int ret = -1;
>> +	int i;
>> +
>> +	aml_vdec_set_curr_ctx(dec_hw, h264_ctx);
>> +
>> +	ret = aml_h264_get_stateless_ctrl_ref(h264_ctx);
>> +	if (ret < 0) {
>> +		dev_err(&ctx->dev->plat_dev->dev, "not ctrl ref for h264 decoder\n");
>> +		goto err_clear_ctx;
>> +	}
>> +
>> +	h264_ctx->new_pic_flag = 1;
>> +	ret = h264_config_params(ctx);
>> +	if (ret < 0)
>> +		goto err_clear_ctx;
>> +
>> +	ret = h264_prepare_input(ctx);
>> +	if (ret < 0)
>> +		goto err_clear_ctx;
>> +
>> +	ret = alloc_colocate_cma(h264_ctx, ctx);
>> +	if (ret < 0)
>> +		goto err_clear_ctx;
>> +
>> +	h264_restore_hw_ctx(ctx);
>> +
>> +	config_decode_mode(ctx);
>> +	/* enable stream input hardware */
>> +	regmap_update_bits(dec_hw->map[DOS_BUS], VLD_MEM_VIFIFO_CONTROL, 0x6, 0x6);
>> +	/* enable hardware timer */
>> +	regmap_write(dec_hw->map[DOS_BUS], NAL_SEARCH_CTL,
>> +		     read_dos_reg(dec_hw, NAL_SEARCH_CTL) | (1 << 16));
>> +	regmap_write(dec_hw->map[DOS_BUS], MDEC_EXTIF_CFG2,
>> +		     read_dos_reg(dec_hw, MDEC_EXTIF_CFG2) | 0x20);
>> +	regmap_write(dec_hw->map[DOS_BUS], NAL_SEARCH_CTL,
>> +		     read_dos_reg(dec_hw, NAL_SEARCH_CTL) & (~0x2));
>> +	regmap_update_bits(dec_hw->map[DOS_BUS], VDEC_ASSIST_MMC_CTRL1,
>> +			   (1 << 3), 0);
>> +
>> +	ctx->int_cond = 0;
>> +	aml_start_vdec_hw(dec_hw);
>> +	h264_ctx->init_flag = 1;
>> +
>> +	regmap_write(dec_hw->map[DOS_BUS], DPB_STATUS_REG, H264_ACTION_SEARCH_HEAD);
>> +
>> +	ret = wait_event_interruptible_timeout(ctx->queue, ctx->int_cond,
>> +					       msecs_to_jiffies(DECODER_TIMEOUT_MS));
>> +
>> +	if (!ret) {
>> +		ret = -1;
>> +		dev_err(&ctx->dev->plat_dev->dev, "dec timeout=%u\n", DECODER_TIMEOUT_MS);
>> +		for (i = 0; i < 16; i++) {	/* 16 : show ucode PC 16 times when timeout */
>> +			dev_dbg(&ctx->dev->plat_dev->dev, "decoder timeout, pc 0x%x\n",
>> +				read_dos_reg(dec_hw, MPC_E));
>> +			usleep_range(10, 20);
>> +		}
>> +		mutex_lock(&dec_hw->ctx_mutex);
>> +		aml_stop_vdec_hw(dec_hw);
>> +		h264_release_decode_spec(dec_hw, ctx);
>> +		dec_hw->curr_ctx = NULL;
>> +		mutex_unlock(&dec_hw->ctx_mutex);
>> +		synchronize_irq(dec_hw->dec_irq);
>> +	} else if (-ERESTARTSYS == ret) {
>> +		ret = -1;
>> +		mutex_lock(&dec_hw->ctx_mutex);
>> +		aml_stop_vdec_hw(dec_hw);
>> +		h264_release_decode_spec(dec_hw, ctx);
>> +		dec_hw->curr_ctx = NULL;
>> +		mutex_unlock(&dec_hw->ctx_mutex);
>> +		synchronize_irq(dec_hw->dec_irq);
>> +		dev_err(&ctx->dev->plat_dev->dev, "dec inter fail\n");
>> +	}
>> +
>> +	h264_ctx->init_flag = 0;
>> +	aml_vdec_set_curr_ctx(dec_hw, NULL);
>> +
>> +	return ret;
>> +
>> +err_clear_ctx:
>> +	/*
>> +	 * Do not leave a stale curr_ctx behind: the threaded IRQ
>> +	 * handler dereferences it whenever it is non-NULL.
>> +	 */
>> +	aml_vdec_set_curr_ctx(dec_hw, NULL);
>> +	return ret;
>> +}
>> diff --git a/drivers/media/platform/amlogic/vdec/h264.h b/drivers/media/platform/amlogic/vdec/h264.h
>> new file mode 100644
>> index 000000000000..830ab3241a1e
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/h264.h
>> @@ -0,0 +1,299 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +#ifndef _H264_H_
>> +#define _H264_H_
>> +
>> +#define RPM_BEGIN           0x0
>> +#define FRAME_IN_DPB        24
>> +#define RPM_END             0x400
>> +#define DPB_OFFSET          0x100
>> +#define MMCO_OFFSET         0x200
>> +#define SPS_OFFSET          0x100
>> +#define PPS_OFFSET          0x300
>> +#define PARAM_BASE_VAL      0x414d
>> +#define MEM_MMCO_BASE       0x01c3000
>> +#define MEM_SPS_BASE        0x01c3c00
>> +#define MEM_PPS_BASE        0x01cbc00
>> +#define MC_TOTAL_SIZE       ((20 + 16) * SZ_1K)
>> +#define MC_SWAP_SIZE        (4 * SZ_1K)
>> +#define LMEM_DUMP_SIZE      4096
>> +#define V_BUF_ADDR_OFFSET   (0x200000 + 0x8000 + 0x20000 + 0x1000)
>> +#define DCAC_READ_MARGIN    (64 * 1024)
>> +#define MC_OFFSET_HEADER    0x0000
>> +#define MC_OFFSET_DATA      0x1000
>> +#define MC_OFFSET_MMCO      0x2000
>> +#define MC_OFFSET_LIST      0x3000
>> +#define MC_OFFSET_SLICE     0x4000
>> +#define MC_OFFSET_MAIN      0x5000
>> +
>> +/* Rename the dos regs */
>> +#define H264_DECODE_INFO    M4_CONTROL_REG
>> +#define INIT_FLAG_REG       AV_SCRATCH_2
>> +#define HEAD_PADDING_REG     AV_SCRATCH_3
>> +#define UCODE_WATCHDOG_REG   AV_SCRATCH_7
>> +#define LMEM_DUMP_ADR       AV_SCRATCH_L
>> +#define DEBUG_REG1          AV_SCRATCH_M
>> +#define DEBUG_REG2          AV_SCRATCH_N
>> +#define FRAME_COUNTER_REG       AV_SCRATCH_I
>> +#define RPM_CMD_REG          AV_SCRATCH_A
>> +#define H264_DECODE_SIZE    AV_SCRATCH_E
>> +#define H264_DECODE_MODE    AV_SCRATCH_4
>> +#define H264_DECODE_SEQINFO    AV_SCRATCH_5
>> +/**
>> + * NAL_SEARCH_CTL: bit 0, enable itu_t35
>> + * NAL_SEARCH_CTL: bit 1, enable mmu
>> + * NAL_SEARCH_CTL: bit 2, detect frame_mbs_only_flag whether switch resolution
>> + * NAL_SEARCH_CTL: bit 3, recover the correct sps pps
>> + * NAL_SEARCH_CTL: bit 7-14,level_idc
>> + * NAL_SEARCH_CTL: bit 15,bitstream_restriction_flag
>> + */
>> +#define NAL_SEARCH_CTL      AV_SCRATCH_9
>> +#define DPB_STATUS_REG      AV_SCRATCH_J
>> +#define ERROR_STATUS_REG    AV_SCRATCH_9
>> +
>> +#define H264_BUFFER_INFO_INDEX      PMV3_X	/* 0xc24 */
>> +#define H264_BUFFER_INFO_DATA       PMV2_X	/* 0xc22 */
>> +#define H264_CURRENT_POC_IDX_RESET  LAST_SLICE_MV_ADDR	/* 0xc30 */
>> +#define H264_CURRENT_POC            LAST_MVY	/* 0xc32 shared with conceal MV */
>> +#define H264_CO_MB_WR_ADDR          VLD_C38
>> +#define H264_CO_MB_RD_ADDR          VLD_C39
>> +#define H264_CO_MB_RW_CTL           VLD_C3D
>> +#define MBY_MBX                     MB_MOTION_MODE
>> +
>> +#define H264_ACTION_SEARCH_HEAD     0xf0
>> +#define H264_ACTION_DECODE_SLICE    0xf1
>> +#define H264_ACTION_CONFIG_DONE     0xf2
>> +#define H264_ACTION_DECODE_NEWPIC   0xf3
>> +#define H264_ACTION_DECODE_START    0xff
>> +
>> +/* RPM memory definition */
>> +#define FIXED_FRAME_RATE_FLAG						0X21
>> +#define OFFSET_DELIMITER_LO						0x2f
>> +#define OFFSET_DELIMITER_HI						0x30
>> +#define SLICE_IPONLY_BREAK						0X5C
>> +#define PREV_MAX_REFERENCE_FRAME_NUM					0X5D
>> +#define EOS								0X5E
>> +#define FRAME_PACKING_TYPE						0X5F
>> +#define OLD_POC_PAR_1							0X60
>> +#define OLD_POC_PAR_2							0X61
>> +#define PREV_MBX							0X62
>> +#define PREV_MBY							0X63
>> +#define ERROR_SKIP_MB_NUM						0X64
>> +#define ERROR_MB_STATUS							0X65
>> +#define L0_PIC0_STATUS							0X66
>> +#define TIMEOUT_COUNTER							0X67
>> +#define BUFFER_SIZE							0X68
>> +#define BUFFER_SIZE_HI							0X69
>> +#define CROPPING_LEFT_RIGHT						0X6A
>> +#define CROPPING_TOP_BOTTOM						0X6B
>> +/**
>> + * sps_flags2:
>> + * bit 3, bitstream_restriction_flag
>> + * bit 2, pic_struct_present_flag
>> + * bit 1, vcl_hrd_parameters_present_flag
>> + * bit 0, nal_hrd_parameters_present_flag
>> + */
>> +#define SPS_FLAGS2							0x6C
>> +#define NUM_REORDER_FRAMES						0x6D
>> +#define MAX_BUFFER_FRAME						0X6E
>> +
>> +#define NON_CONFORMING_STREAM						0X70
>> +#define RECOVERY_POINT							0X71
>> +#define POST_CANVAS							0X72
>> +#define POST_CANVAS_H							0X73
>> +#define SKIP_PIC_COUNT							0X74
>> +#define TARGET_NUM_SCALING_LIST						0X75
>> +#define FF_POST_ONE_FRAME						0X76
>> +#define PREVIOUS_BIT_CNT						0X77
>> +#define MB_NOT_SHIFT_COUNT						0X78
>> +#define PIC_STATUS							0X79
>> +#define FRAME_COUNTER							0X7A
>> +#define NEW_SLICE_TYPE							0X7B
>> +#define NEW_PICTURE_STRUCTURE						0X7C
>> +#define NEW_FRAME_NUM							0X7D
>> +#define NEW_IDR_PIC_ID							0X7E
>> +#define IDR_PIC_ID							0X7F
>> +
>> +/* h264 LOCAL */
>> +#define NAL_UNIT_TYPE							0X80
>> +#define NAL_REF_IDC							0X81
>> +#define SLICE_TYPE							0X82
>> +#define LOG2_MAX_FRAME_NUM						0X83
>> +#define FRAME_MBS_ONLY_FLAG						0X84
>> +#define PIC_ORDER_CNT_TYPE						0X85
>> +#define LOG2_MAX_PIC_ORDER_CNT_LSB					0X86
>> +#define PIC_ORDER_PRESENT_FLAG						0X87
>> +#define REDUNDANT_PIC_CNT_PRESENT_FLAG					0X88
>> +#define PIC_INIT_QP_MINUS26						0X89
>> +#define DEBLOCKING_FILTER_CONTROL_PRESENT_FLAG				0X8A
>> +#define NUM_SLICE_GROUPS_MINUS1						0X8B
>> +#define MODE_8X8_FLAGS							0X8C
>> +#define ENTROPY_CODING_MODE_FLAG					0X8D
>> +#define SLICE_QUANT							0X8E
>> +#define TOTAL_MB_HEIGHT							0X8F
>> +#define PICTURE_STRUCTURE						0X90
>> +#define TOP_INTRA_TYPE							0X91
>> +#define RV_AI_STATUS							0X92
>> +#define AI_READ_START							0X93
>> +#define AI_WRITE_START							0X94
>> +#define AI_CUR_BUFFER							0X95
>> +#define AI_DMA_BUFFER							0X96
>> +#define AI_READ_OFFSET							0X97
>> +#define AI_WRITE_OFFSET							0X98
>> +#define AI_WRITE_OFFSET_SAVE						0X99
>> +#define RV_AI_BUFF_START						0X9A
>> +#define I_PIC_MB_COUNT							0X9B
>> +#define AI_WR_DCAC_DMA_CTRL						0X9C
>> +#define SLICE_MB_COUNT							0X9D
>> +#define PICTYPE								0X9E
>> +#define SLICE_GROUP_MAP_TYPE						0X9F
>> +#define MB_TYPE								0XA0
>> +#define MB_AFF_ADDED_DMA						0XA1
>> +#define PREVIOUS_MB_TYPE						0XA2
>> +#define WEIGHTED_PRED_FLAG						0XA3
>> +#define WEIGHTED_BIPRED_IDC						0XA4
>> +/* bit 3:2 - PICTURE_STRUCTURE
>> + * bit 1 - MB_ADAPTIVE_FRAME_FIELD_FLAG
>> + * bit 0 - FRAME_MBS_ONLY_FLAG
>> + */
>> +#define MBFF_INFO							0XA5
>> +#define TOP_INTRA_TYPE_TOP						0XA6
>> +#define RV_AI_BUFF_INC							0xA7
>> +#define DEFAULT_MB_INFO_LO						0xA8
>> +/* 0 -- no need to read
>> + * 1 -- need to wait Left
>> + * 2 -- need to read Intra
>> + * 3 -- need to read back MV
>> + */
>> +#define NEED_READ_TOP_INFO						0xA9
>> +/* 0 -- idle
>> + * 1 -- wait Left
>> + * 2 -- reading top Intra
>> + * 3 -- reading back MV
>> + */
>> +#define READ_TOP_INFO_STATE						0xAA
>> +#define DCAC_MBX							0xAB
>> +#define TOP_MB_INFO_OFFSET						0xAC
>> +#define TOP_MB_INFO_RD_IDX						0xAD
>> +#define TOP_MB_INFO_WR_IDX						0xAE
>> +
>> +#define VLD_NO_WAIT	 0
>> +#define VLD_WAIT_BUFFER 1
>> +#define VLD_WAIT_HOST   2
>> +#define VLD_WAIT_GAP	3
>> +
>> +#define VLD_WAITING							0xAF
>> +
>> +#define MB_X_NUM							0xB0
>> +#define MB_HEIGHT							0xB2
>> +#define MBX								0xB3
>> +#define TOTAL_MBY							0xB4
>> +#define INTR_MSK_SAVE							0xB5
>> +#define NEED_DISABLE_PPE						0xB6
>> +#define IS_NEW_PICTURE							0XB7
>> +#define PREV_NAL_REF_IDC						0XB8
>> +#define PREV_NAL_UNIT_TYPE						0XB9
>> +#define FRAME_MB_COUNT							0XBA
>> +#define REF_IDC_OVERRIDE_FLAG					0XBB
>> +#define SLICE_GROUP_CHANGE_RATE						0XBC
>> +#define SLICE_GROUP_CHANGE_CYCLE_LEN					0XBD
>> +#define DELAY_LENGTH							0XBE
>> +#define PICTURE_STRUCT							0XBF
>> +#define DCAC_PREVIOUS_MB_TYPE						0xC1
>> +
>> +#define TIME_STAMP							0XC2
>> +#define H_TIME_STAMP							0XC3
>> +#define VPTS_MAP_ADDR							0XC4
>> +#define H_VPTS_MAP_ADDR							0XC5
>> +#define PIC_INSERT_FLAG							0XC7
>> +#define TIME_STAMP_START						0XC8
>> +#define TIME_STAMP_END							0XDF
>> +#define OFFSET_FOR_NON_REF_PIC						0XE0
>> +#define OFFSET_FOR_TOP_TO_BOTTOM_FIELD					0XE2
>> +#define MAX_REFERENCE_FRAME_NUM						0XE4
>> +#define FRAME_NUM_GAP_ALLOWED						0XE5
>> +#define NUM_REF_FRAMES_IN_PIC_ORDER_CNT_CYCLE				0XE6
>> +#define PROFILE_IDC_MMCO						0XE7
>> +#define LEVEL_IDC_MMCO							0XE8
>> +#define FRAME_SIZE_IN_MB						0XE9
>> +#define DELTA_PIC_ORDER_ALWAYS_ZERO_FLAG				0XEA
>> +#define PPS_NUM_REF_IDX_L0_ACTIVE_MINUS1				0XEB
>> +#define PPS_NUM_REF_IDX_L1_ACTIVE_MINUS1				0XEC
>> +#define CURRENT_SPS_ID							0XED
>> +#define CURRENT_PPS_ID							0XEE
>> +/* bit 0 - sequence parameter set may change
>> + * bit 1 - picture parameter set may change
>> + * bit 2 - new dpb just inited
>> + * bit 3 - IDR picture not decoded yet
>> + * bit 5:4 - 0: mb level code loaded 1: picture
>> + * level code loaded 2: slice level code loaded
>> + */
>> +#define DECODE_STATUS							0XEF
>> +#define FIRST_MB_IN_SLICE						0XF0
>> +#define PREV_MB_WIDTH							0XF1
>> +#define PREV_FRAME_SIZE_IN_MB						0XF2
>> +/* bit 0 - aspect_ratio_info_present_flag
>> + * bit 1 - timing_info_present_flag
>> + * bit 2 - nal_hrd_parameters_present_flag
>> + * bit 3 - vcl_hrd_parameters_present_flag
>> + * bit 4 - pic_struct_present_flag
>> + * bit 5 - bitstream_restriction_flag
>> + */
>> +#define VUI_STATUS							0XF4
>> +#define ASPECT_RATIO_IDC						0XF5
>> +#define ASPECT_RATIO_SAR_WIDTH						0XF6
>> +#define ASPECT_RATIO_SAR_HEIGHT						0XF7
>> +#define NUM_UNITS_IN_TICK						0XF8
>> +#define TIME_SCALE							0XFA
>> +#define CURRENT_PIC_INFO						0XFC
>> +#define DPB_BUFFER_INFO							0XFD
>> +#define REFERENCE_POOL_INFO						0XFE
>> +#define REFERENCE_LIST_INFO						0XFF
>> +
>> +#define REORDER_CMD_MAX             66
>> +
>> +/* config parameters to DDR lmem */
>> +#define GET_SPS_PROFILE_IDC(x)       (((x) & 0xff) << 8)
>> +#define GET_SPS_LEVEL_IDC(x)         ((x) & 0xff)
>> +#define GET_SPS_SEQ_PARAM_SET_ID(x)       (((x) & 0x1f) << 8)
>> +#define GET_SPS_CHROMA_FORMAT_IDC(x)      ((x) << 8)
>> +#define GET_SPS_NUM_REF_FRAMES(x)         ((x) & 0xff)
>> +#define GET_SPS_GAPS_ALLOWED_FLAG(x)      ((x) << 8)
>> +#define GET_SPS_LOG2_MAX_FRAME_NUM(x)     ((x) + 4)
>> +#define GET_SPS_PIC_ORDER_CNT_LSB(x)      ((x) + 4)
>> +#define GET_SPS_PIC_ORDER_TYPE(x)         (x)
>> +#define GET_SPS_OFFSET_FOR_NONREF_PIC_HIGH(x)      (((x) & 0xffff0000) >> 16)
>> +#define GET_SPS_OFFSET_FOR_NONREF_PIC_LOW(x)         ((x) & 0xffff)
>> +#define GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_HIGH(x)      (((x) & 0xffff0000) >> 16)
>> +#define GET_SPS_OFFSET_FOR_TOP_BOT_FIELD_LOW(x)         ((x) & 0xffff)
>> +#define GET_SPS_PIC_WIDTH_IN_MBS(x)       ((x) + 1)
>> +#define GET_SPS_PIC_HEIGHT_IN_MBS(x)      ((x) + 1)
>> +#define GET_SPS_DIRECT_8X8_FLAGS(x)       (((x) & 0x1) << 2)
>> +#define GET_SPS_MB_ADAPTIVE_FRAME_FIELD_FLAGS(x)       (((x) & 0x1) << 1)
>> +#define GET_SPS_FRAME_MBS_ONLY_FLAGS(x)   ((x) & 0x1)
>> +
>> +#define GET_PPS_PIC_PARAM_SET_ID(x)       ((x) & 0xff)
>> +#define GET_PPS_SEQ_PARAM_SET_ID(x)       (((x) & 0x1f) << 8)
>> +#define GET_PPS_ENTROPY_CODING_MODE_FLAG(x)  (((x) & 0x1) << 13)
>> +#define GET_PPS_PIC_ORDER_PRESENT_FLAG(x)    (((x) & 0x1) << 14)
>> +#define GET_PPS_NUM_IDX_REF_L0_MINUS1(x)       ((x) & 0x1f)
>> +#define GET_PPS_NUM_IDX_REF_L1_MINUS1(x)       (((x) & 0x1f) << 5)
>> +#define GET_PPS_WEIGHTED_PRED_FLAG(x)         (((x) & 0x1) << 10)
>> +#define GET_PPS_WEIGHTED_BIPRED_IDC(x)        (((x) & 0x3) << 11)
>> +#define GET_PPS_INIT_QS_MINUS26(x)           (((x) & 0xff) << 8)
>> +#define GET_PPS_INIT_QP_MINUS26(x)           ((x) & 0xff)
>> +#define GET_PPS_CHROMA_QP_INDEX_OFFSET(x)   ((x) & 0xff)
>> +#define GET_PPS_DEBLOCK_FILTER_CTRL_PRESENT_FLAG(x)   (((x) & 0x1) << 8)
>> +#define GET_PPS_CONSTRAIN_INTRA_PRED_FLAG(x)          (((x) & 0x1) << 9)
>> +#define GET_PPS_REDUNDANT_PIC_CNT_PRESENT_FLAG(x)     (((x) & 0x1) << 10)
>> +#define GET_PPS_SCALING_MATRIX_PRESENT_FLAG(x)        (((x) & 0x1) << 1)
>> +#define GET_PPS_TRANSFORM_8X8_FLAG(x)                 ((x) & 0x1)
>> +#define GET_PPS_GET_SECOND_CHROMA_QP_OFFSET(x)        (x)
>> +
>> +int aml_h264_init(void *priv);
>> +void aml_h264_exit(void *priv);
>> +int aml_h264_dec_run(void *priv);
>> +
>> +#endif
>> diff --git a/drivers/media/platform/amlogic/vdec/reg_defines.h b/drivers/media/platform/amlogic/vdec/reg_defines.h
>> new file mode 100644
>> index 000000000000..ea50018a078d
>> --- /dev/null
>> +++ b/drivers/media/platform/amlogic/vdec/reg_defines.h
>> @@ -0,0 +1,177 @@
>> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
>> +/*
>> + * Copyright (C) 2025 Amlogic, Inc. All rights reserved
>> + */
>> +
>> +#ifndef _REG_DEFINES_H_
>> +#define _REG_DEFINES_H_
>> +
>> +#define REG_ALIGN(x) ((x) << 2)
>> +
>> +#define VDEC_ASSIST_MMC_CTRL0        REG_ALIGN(0x0001)
>> +#define VDEC_ASSIST_MMC_CTRL1        REG_ALIGN(0x0002)
>> +
>> +#define VDEC_ASSIST_CANVAS_BLK32     REG_ALIGN(0x0005)
>> +
>> +#define VDEC_ASSIST_MBOX1_CLR_REG    REG_ALIGN(0x0075)
>> +#define VDEC_ASSIST_MBOX1_MASK       REG_ALIGN(0x0076)
>> +
>> +#define MPSR                         REG_ALIGN(0x0301)
>> +#define MPC_P                        REG_ALIGN(0x0306)
>> +#define MPC_D                        REG_ALIGN(0x0307)
>> +#define MPC_E                        REG_ALIGN(0x0308)
>> +#define MPC_W                        REG_ALIGN(0x0309)
>> +#define CPSR                         REG_ALIGN(0x0321)
>> +#define IMEM_DMA_CTRL                REG_ALIGN(0x0340)
>> +#define IMEM_DMA_ADR                 REG_ALIGN(0x0341)
>> +#define IMEM_DMA_COUNT               REG_ALIGN(0x0342)
>> +#define WRRSP_IMEM                   REG_ALIGN(0x0343)
>> +#define LMEM_DMA_CTRL                REG_ALIGN(0x0350)
>> +#define WRRSP_LMEM                   REG_ALIGN(0x0353)
>> +
>> +#define PSCALE_CTRL                  REG_ALIGN(0x0911)
>> +#define GCLK_EN                      REG_ALIGN(0x0983)
>> +#define MDEC_PIC_DC_CTRL             REG_ALIGN(0x098e)
>> +#define MDEC_PIC_DC_MUX_CTRL         REG_ALIGN(0x098d)
>> +#define ANC0_CANVAS_ADDR             REG_ALIGN(0x0990)
>> +#define ANC1_CANVAS_ADDR             REG_ALIGN(0x0991)
>> +#define ANC2_CANVAS_ADDR             REG_ALIGN(0x0992)
>> +#define ANC3_CANVAS_ADDR             REG_ALIGN(0x0993)
>> +#define ANC4_CANVAS_ADDR             REG_ALIGN(0x0994)
>> +#define ANC5_CANVAS_ADDR             REG_ALIGN(0x0995)
>> +#define ANC6_CANVAS_ADDR             REG_ALIGN(0x0996)
>> +#define ANC7_CANVAS_ADDR             REG_ALIGN(0x0997)
>> +#define ANC8_CANVAS_ADDR             REG_ALIGN(0x0998)
>> +#define ANC9_CANVAS_ADDR             REG_ALIGN(0x0999)
>> +#define ANC10_CANVAS_ADDR            REG_ALIGN(0x099a)
>> +#define ANC11_CANVAS_ADDR            REG_ALIGN(0x099b)
>> +#define ANC12_CANVAS_ADDR            REG_ALIGN(0x099c)
>> +#define ANC13_CANVAS_ADDR            REG_ALIGN(0x099d)
>> +#define ANC14_CANVAS_ADDR            REG_ALIGN(0x099e)
>> +#define ANC15_CANVAS_ADDR            REG_ALIGN(0x099f)
>> +#define ANC16_CANVAS_ADDR            REG_ALIGN(0x09a0)
>> +#define ANC17_CANVAS_ADDR            REG_ALIGN(0x09a1)
>> +#define ANC18_CANVAS_ADDR            REG_ALIGN(0x09a2)
>> +#define ANC19_CANVAS_ADDR            REG_ALIGN(0x09a3)
>> +#define ANC20_CANVAS_ADDR            REG_ALIGN(0x09a4)
>> +#define ANC21_CANVAS_ADDR            REG_ALIGN(0x09a5)
>> +#define ANC22_CANVAS_ADDR            REG_ALIGN(0x09a6)
>> +#define ANC23_CANVAS_ADDR            REG_ALIGN(0x09a7)
>> +#define ANC24_CANVAS_ADDR            REG_ALIGN(0x09a8)
>> +#define ANC25_CANVAS_ADDR            REG_ALIGN(0x09a9)
>> +#define ANC26_CANVAS_ADDR            REG_ALIGN(0x09aa)
>> +#define ANC27_CANVAS_ADDR            REG_ALIGN(0x09ab)
>> +#define ANC28_CANVAS_ADDR            REG_ALIGN(0x09ac)
>> +#define ANC29_CANVAS_ADDR            REG_ALIGN(0x09ad)
>> +#define ANC30_CANVAS_ADDR            REG_ALIGN(0x09ae)
>> +#define ANC31_CANVAS_ADDR            REG_ALIGN(0x09af)
>> +#define DBKR_CANVAS_ADDR             REG_ALIGN(0x09b0)
>> +#define DBKW_CANVAS_ADDR             REG_ALIGN(0x09b1)
>> +#define REC_CANVAS_ADDR              REG_ALIGN(0x09b2)
>> +#define CURR_CANVAS_CTRL             REG_ALIGN(0x09b3)
>> +#define MDEC_PIC_DC_THRESH           REG_ALIGN(0x09b8)
>> +#define AV_SCRATCH_0                 REG_ALIGN(0x09c0)
>> +#define AV_SCRATCH_1                 REG_ALIGN(0x09c1)
>> +#define AV_SCRATCH_2                 REG_ALIGN(0x09c2)
>> +#define AV_SCRATCH_3                 REG_ALIGN(0x09c3)
>> +#define AV_SCRATCH_4                 REG_ALIGN(0x09c4)
>> +#define AV_SCRATCH_5                 REG_ALIGN(0x09c5)
>> +#define AV_SCRATCH_6                 REG_ALIGN(0x09c6)
>> +#define AV_SCRATCH_7                 REG_ALIGN(0x09c7)
>> +#define AV_SCRATCH_8                 REG_ALIGN(0x09c8)
>> +#define AV_SCRATCH_9                 REG_ALIGN(0x09c9)
>> +#define AV_SCRATCH_A                 REG_ALIGN(0x09ca)
>> +#define AV_SCRATCH_B                 REG_ALIGN(0x09cb)
>> +#define AV_SCRATCH_C                 REG_ALIGN(0x09cc)
>> +#define AV_SCRATCH_D                 REG_ALIGN(0x09cd)
>> +#define AV_SCRATCH_E                 REG_ALIGN(0x09ce)
>> +#define AV_SCRATCH_F                 REG_ALIGN(0x09cf)
>> +#define AV_SCRATCH_G                 REG_ALIGN(0x09d0)
>> +#define AV_SCRATCH_H                 REG_ALIGN(0x09d1)
>> +#define AV_SCRATCH_I                 REG_ALIGN(0x09d2)
>> +#define AV_SCRATCH_J                 REG_ALIGN(0x09d3)
>> +#define AV_SCRATCH_K                 REG_ALIGN(0x09d4)
>> +#define AV_SCRATCH_L                 REG_ALIGN(0x09d5)
>> +#define AV_SCRATCH_M                 REG_ALIGN(0x09d6)
>> +#define AV_SCRATCH_N                 REG_ALIGN(0x09d7)
>> +#define WRRSP_VLD                    REG_ALIGN(0x09da)
>> +#define MDEC_DOUBLEW_CFG0            REG_ALIGN(0x09db)
>> +#define MDEC_DOUBLEW_CFG1            REG_ALIGN(0x09dc)
>> +#define MDEC_DOUBLEW_CFG2            REG_ALIGN(0x09dd)
>> +#define MDEC_DOUBLEW_CFG3            REG_ALIGN(0x09de)
>> +#define MDEC_DOUBLEW_CFG4            REG_ALIGN(0x09df)
>> +#define MDEC_DOUBLEW_CFG5            REG_ALIGN(0x09e0)
>> +#define MDEC_DOUBLEW_CFG6            REG_ALIGN(0x09e1)
>> +#define MDEC_DOUBLEW_CFG7            REG_ALIGN(0x09e2)
>> +#define MDEC_DOUBLEW_STATUS          REG_ALIGN(0x09e3)
>> +#define MDEC_EXTIF_CFG0              REG_ALIGN(0x09e4)
>> +
>> +#define MDEC_EXTIF_CFG1              REG_ALIGN(0x09e5)
>> +#define MDEC_EXTIF_CFG2              REG_ALIGN(0x09e6)
>> +
>> +#define POWER_CTL_VLD                REG_ALIGN(0x0c08)
>> +#define VLD_DECODE_CONTROL           REG_ALIGN(0x0c18)
>> +
>> +#define PMV1_X                       REG_ALIGN(0x0c20)
>> +#define PMV1_Y                       REG_ALIGN(0x0c21)
>> +#define PMV2_X                       REG_ALIGN(0x0c22)
>> +#define PMV2_Y                       REG_ALIGN(0x0c23)
>> +#define PMV3_X                       REG_ALIGN(0x0c24)
>> +#define PMV3_Y                       REG_ALIGN(0x0c25)
>> +#define PMV4_X                       REG_ALIGN(0x0c26)
>> +#define PMV4_Y                       REG_ALIGN(0x0c27)
>> +#define M4_TABLE_SELECT              REG_ALIGN(0x0c28)
>> +#define M4_CONTROL_REG               REG_ALIGN(0x0c29)
>> +#define BLOCK_NUM                    REG_ALIGN(0x0c2a)
>> +#define PATTERN_CODE                 REG_ALIGN(0x0c2b)
>> +#define MB_INFO                      REG_ALIGN(0x0c2c)
>> +#define VLD_DC_PRED                  REG_ALIGN(0x0c2d)
>> +#define VLD_ERROR_MASK               REG_ALIGN(0x0c2e)
>> +#define VLD_DC_PRED_C                REG_ALIGN(0x0c2f)
>> +#define LAST_SLICE_MV_ADDR           REG_ALIGN(0x0c30)
>> +#define LAST_MVX                     REG_ALIGN(0x0c31)
>> +#define LAST_MVY                     REG_ALIGN(0x0c32)
>> +
>> +#define MB_MOTION_MODE               REG_ALIGN(0x0c07)
>> +#define VIFF_BIT_CNT                 REG_ALIGN(0x0c1a)
>> +#define M4_CONTROL_REG               REG_ALIGN(0x0c29)
>> +#define VLD_C38                      REG_ALIGN(0x0c38)
>> +#define VLD_C39                      REG_ALIGN(0x0c39)
>> +#define VLD_SHIFT_STATUS             REG_ALIGN(0x0c3b)
>> +#define VLD_C3D                      REG_ALIGN(0x0c3d)
>> +#define VLD_MEM_VIFIFO_START_PTR     REG_ALIGN(0x0c40)
>> +#define VLD_MEM_VIFIFO_CURR_PTR      REG_ALIGN(0x0c41)
>> +#define VLD_MEM_VIFIFO_END_PTR       REG_ALIGN(0x0c42)
>> +#define VLD_MEM_VIFIFO_BYTES_AVAIL   REG_ALIGN(0x0c43)
>> +#define VLD_MEM_VIFIFO_CONTROL       REG_ALIGN(0x0c44)
>> +#define VLD_MEM_VIFIFO_WP            REG_ALIGN(0x0c45)
>> +#define VLD_MEM_VIFIFO_RP            REG_ALIGN(0x0c46)
>> +#define VLD_MEM_VIFIFO_LEVEL         REG_ALIGN(0x0c47)
>> +#define VLD_MEM_VIFIFO_BUF_CNTL      REG_ALIGN(0x0c48)
>> +
>> +#define VCOP_CTRL_REG                REG_ALIGN(0x0e00)
>> +#define RV_AI_MB_COUNT               REG_ALIGN(0x0e0c)
>> +#define IQIDCT_CONTROL               REG_ALIGN(0x0e0e)
>> +#define DCAC_DDR_BYTE64_CTL          REG_ALIGN(0x0e1d)
>> +
>> +#define VDEC2_IMEM_DMA_CTRL          REG_ALIGN(0x2340)
>> +#define VDEC2_IMEM_DMA_ADR           REG_ALIGN(0x2341)
>> +#define VDEC2_IMEM_DMA_COUNT         REG_ALIGN(0x2342)
>> +
>> +#define DOS_SW_RESET0                REG_ALIGN(0x3f00)
>> +#define DOS_GCLK_EN0                 REG_ALIGN(0x3f01)
>> +#define DOS_GCLK_EN1                 REG_ALIGN(0x3f09)
>> +#define DOS_GCLK_EN3                 REG_ALIGN(0x3f35)
>> +
>> +#define DOS_MEM_PD_VDEC              REG_ALIGN(0x3f30)
>> +#define DOS_MEM_PD_VDEC2             REG_ALIGN(0x3f31)
>> +#define DOS_MEM_PD_HCODEC            REG_ALIGN(0x3f32)
>> +/*add from M8M2*/
>> +#define DOS_MEM_PD_HEVC              REG_ALIGN(0x3f33)
>> +
>> +#define DOS_SW_RESET3                REG_ALIGN(0x3f34)
>> +#define DOS_GCLK_EN3                 REG_ALIGN(0x3f35)
>> +#define DOS_HEVC_INT_EN              REG_ALIGN(0x3f36)
>> +
>> +#endif
>> +
>
> I skipped a lot, you really have to split this up, explain each part and how you
> decided to do X or Y. I can't believe you've reached v12, what was these version
> doing? I don't remember seeing much review by anyone other then DT maintainers,
> did you do 12 version of DT? Maybe check ARM submission from last week, its not
> so good, but well broken down, you can also check the Apple driver from the
> Asahi team. I'm sure some of my comment are inaccurate, but its a big blob, not
> much to build on. The idea is that you break things in part that are logical,
> and so that we can get the lower part review, and at each revision we can focus
> on the next part. Should have been possible in 12 versions really.

Yes, thank you very much for all your feedbacks. It's really hard to 
review such a big patch. I'll refer to other drivers and split this big 
one.

The following changes will be made in the next version:

 1.
    Address all the review comments from you and Krzysztof on v12.
 2.
    Add support for interlaced streams in for H.264 codec.
 3.
    Add support for custom quantization matrices.
 4.
    Split this patch into at least 4 parts: a) V4L2 interface layer, b)
    H.264 decoder layer, c) hardware management layer, d) firmware
    loading layer.

>
> Nicolas

BRs

Zhentao

