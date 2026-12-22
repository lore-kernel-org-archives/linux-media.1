Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921361;
	b=p7dJMa2YDj4foVPxLo7Edg8GCJ5BiYpZWnn2HiOkXQPlts2TA8X1t5oym/CjuaTnQOXV
	 KtyzlezA+vPdvZeLffjFmeUHLhE6e7XG8GbZ/LOL5p5gFbf1NXWC6nqZl+WQNChj1zAbZ
	 kblSIMq03/7eN//VrZULwhO6a6QUV/Gvu0UvHIz9sEgb+UxTEUKJ/umRQQU671UtredOu
	 ZDKf5BCqLPxitdG1AzqqL4/Cy3p3MMru7GO/h2Nlve6F2VJbhT88YneR+flL2xJy84FCC
	 Gs8NDMYsDZ8HNBcqaUOhFxMF+Jf4SXRhzuD5qg+UhvJI9F7U1BXPhB6zOtE7+pApY3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921361;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=ROKNqs15yJu+fWXhCpaWE+fzKnhMr+dGugcrW+4v+tg=;
	b=wfayCnBfQkhdBYPR/8mzog7v6/iG7hfmZ3zaNKTRwuNrO4DPQQRJAZVJW54wQhGTpZpH
	 ZxuR++KkYNA5c3PsjvapeOvHFkEIKtCS3HampEg+ullFuZbCgYjNPwPcE61P4dv13ls35
	 8b6SjPsGHIV0+BYE/2QeyqjaP7ttM5MVslVEDhz1CZ0UxFAlQ79b98tXxYRp4rtcZfax2
	 w6GjTus+sjFbqsrwkxSkXairFv9lwPghn/0GwOduLxDahUt/Ytl+umdgDmpORlJB0Tqb7
	 1FLIXhn28azq9xDY9f7D7/58mc0198xNL+b0axlQLvtT83vaHo6pJs+EAxKJJd7+zMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VqP+ttft;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.15
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013015.outbound.protection.outlook.com [40.107.159.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC9F606A33A;
	Tue, 22 Dec 2026 06:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC9F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VqP+ttft
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mLShPnEUZmk1hpNHN7kmQdEdUjFmjxIhovyNCwgMA/lxhzRQfLIrh8ltdLvTaFI/YifkM9EkSb0sAR/VyeFulTQa0jXwN9/pfg3IUpCGtDUiWz3kdMWKHk7C+gvcloUrylUguTfqHurUMu2u6f9i/LO6SorwMi0r20c1i3lS4mDvmMwCNylI2ZT7I4cj202ghDrKxGSXcWLxPTzMDDbzqEfhoF/tEH/8xrCoKXkEfv0TzlDZXhgtO700UlGqSPIfYnsGicIooJfxyQrV6Rxxn0Hb6MANK2i+IjUtYDLEq+5yORWlNW2uK86XEZYlGmK6CZ6yug2+210qLCz10NY6vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ROKNqs15yJu+fWXhCpaWE+fzKnhMr+dGugcrW+4v+tg=;
 b=f6AY2h7/WEVl6evB0RiM0dCPcpPNogkX0jeyRtmWvB4geKP4FX7qQySacfLPFd8XrGjh0Hw1teDlzVnrpyLtzV9BOW21oMPk+CF7CPaJSFe05R5lnqwgiOFKGhHoUElaOmvZlR4CckSpSmVpmdFAFOlkN0t71AHbGwGYVu9aM2Nzdqw1JlF8FuqGeqx5li1Vswt50OAaER4LGnX72UzXGfQTAOf8aWbr0T9P5f3jVKg5PUSYS9ID44bJVEZt0Gj/eYqRtsqAihMrW/HRneWJdjAGysY0Wn5oHQsqcR2RuN+MydiqE0BC9+mXJZ6D+vrTQ9dgnyY8I0qRiuwfhGJ9cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ROKNqs15yJu+fWXhCpaWE+fzKnhMr+dGugcrW+4v+tg=;
 b=VqP+ttft8IZGRI+tzlAP8CjRYdAtKiPEJNzePSTZXwY/0sXAphDdyo2nyE0cyiE+2WJ00hJ/MhQY8fYOWJ5Vhz30yTDFbaz4JaX1v0JLBZKZVsC4hGy0MdAIZ6717S1voa1gvgD3FhhXVgmZq26Hj3/qKchYPB95rR7D0oZm4qJB+wQ3K95Je44ze3I9Jf2sSwoM/Q3ZLE/WUvKk2RtWf6ithURRyEIiwfeqTg/3/K7fvxTkB8HsUTQGWygpuN9J0WyFtrKZTfy2g+Z7dOBZj1GlVsxavjxTRm2N9GUfP7ayjY4qnZcRwfv1kcaO2TxszwTeYnf6mP0EYp1rHw9Xbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by PA2PR04MB674656.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:35:58 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:58 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:43 +0900
Subject: [PATCH v2 6/8] media: amphion: Remove unused core shutdown hook
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-6-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SIAPR03CA0026.apcprd03.prod.outlook.com
 (2603:1096:4:289::14) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|PA2PR04MB674656:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3bd232c5-8c09-4c3b-a3e4-07f2946b09f5
request-id: 91c68f12-bf01-4419-a596-08df5ff5d6a0
X-MS-Office365-Filtering-Correlation-Id: 91c68f12-bf01-4419-a596-08df5ff5d6a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|376014|23010399003|56012099006|11063799006|22082099003|260925021311599003|260925021911599003|18002099003|260925022911599003|10067099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	gMDyp3arCiZVHF919dHDImsv8TK6Z8kwbdHnMUSJOkdoWBN5a0xOKdLEHum86tx7FYa3lH+uUlaII3pzCgr5t98fvrPtsYvuddIapgb264QrS2IGY/NxUmt6hPZPqQKGxOhEXx4ZgoceGUGiWNJ8zCfRv9/lMpfET7KeHW+ohMmaIh5OKoQNaJ2bB9vgi6reZu8rZQ5bfrOzH/We9+dVz6x26AqMhxwFzflwlHOI/8I/H2VDanvKeD7EKG5dtuRFn2NfxYTNROduLhNjbN/y2Nad5IMLrpHKSYWIz/BjFeM2zUttOVfsR0XqZlNzFrpjSJYpDtm4IRbWrLcH7xnftDCSzh+nRJJ+m4Z/QMdlOfeOcE+Hda2+cKUWyPGcjr5m/DXh5FH5u7WQaGkkHFxhjqMzH5byvAk+IhwTXlKuTTPRSwAt7pdkaquRTxHL17OM2o8nQjhyUyrpSsKBYxZl7bUObbhTazCA/jQpIk3iD+k7V+Kr0HKsYJM9WA8jpDPLwms6HRY5bt4jforD4F7HBBn0SnHw5sCPy7+2g7wQ+hBDWVngITAoVUOujDMk5p8fx4b6/F7vTMUVTXHDchbgz1VOKUKJo7aL42WZz9s/rbb5ik+WOtnKotHNZGfbshqnZGyXdP6ka1/IXgj4+yNXylaeZJc3tqf4r4iQoimbbKY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(376014)(23010399003)(56012099006)(11063799006)(22082099003)(260925021311599003)(260925021911599003)(18002099003)(260925022911599003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?USswdVlhb3Q5ejU2VWM3RXpHVWdxSTdEeFZPZXgrTHNDbjd2VHlmQm1rQ2xj?=
 =?utf-8?B?U2FIaFgzVUhWMzFoZlVVd2NheU5GbUdwOXBoUkpaSFJMWmpETGhRc3Mxc0dU?=
 =?utf-8?B?WXpTck9DbFdDZHM2Z25UMXpQUjJYUG8zalVFWGpOdFgwNFlGcmVJR0IwcEI2?=
 =?utf-8?B?VjBQM2VjSlZGZ2JHSVdITTR0S0ZJWEdTUWhDN0VBQzYram1iWWNCTmw2Ty9I?=
 =?utf-8?B?UVhzcmplV01UT2FSUS9MSGVnWGpwM3QwU0pUenhEd0NrcURqZWwzMERsMSt0?=
 =?utf-8?B?bzR5VnJsRlYzQndBMCtLdXVMZkF3SFgyOTJxZ0hqK0JjRFNxejhINjdRS2N4?=
 =?utf-8?B?WjZKS1BseEhEMnhwS1BSczVGT050VnlxZ1ZMUEFpT21XUTFnaGtQZmE3TkRr?=
 =?utf-8?B?Y3RGeDBxMUNTdUFBM05GL3YvOFZlN1AyVVhOelU5c1JWdHpqTXBBMkdYRDFw?=
 =?utf-8?B?alYyU1F5cGl1bVo3Q090enJsTjN3TGlya1pqWWdlTXc2SHdGcTVYaTlybmxY?=
 =?utf-8?B?WlUxY0VCbm5pVGJJdWNCMlN1NnlvbmcwUTVHVllHTkd6clhYeHZybUd1T0d0?=
 =?utf-8?B?bkNQbUd3MnlaaVZudTRhL21zcGhMT3RKRVhhUVVZWEU0OENielFHM2RJL0tM?=
 =?utf-8?B?a2lvWlYzTVQ1TEdLb1VpQkRwMlBnWDZYeGdnMEcvYUtjMnp3RXlTYWlLcUVI?=
 =?utf-8?B?NUZkVGxTWDFUeW53OWhsM3JCdldwK0VWRURUanI3VmllYmlqRElnSFh2c2dL?=
 =?utf-8?B?cWZwekFUQTFBaUJwa2tGbkNhellESmxtWERzSmlINHBmMkp3SWVoS3ROMWFV?=
 =?utf-8?B?S2ZucUJ5ejlqYm5RYzZ6RFRoRkRFYldBSjBYVU9kdTJFWFpqRlJyTWtnQ2M0?=
 =?utf-8?B?RUh3SzhHc29kSVh1VFZkb1c1ZlNSNnpwdkQwcnpjbFZMZWdRemRvTEdaWUFu?=
 =?utf-8?B?V1VoZTdTNTJTSWZrT2xKZFBURlNQWHhIcUtwTDUxUktHeDZYZWxwNXJhcUZH?=
 =?utf-8?B?V005R3RuaXIyTW5XaU1IdnBhQi9hSFRGL2lJMUVrV3AvQkk5WUI2WW1hbjNC?=
 =?utf-8?B?RnVpajVPdHM1UmRDaTYwSXlLczZ3U3JBMlhEL1JZK0FoN2V5U2VGTlNBSEpB?=
 =?utf-8?B?cWNGZnBoU2hKMmpKRWc2bERuK2ljOEd4aGYycVdSYlN5anlWYzlkdGlGeDJK?=
 =?utf-8?B?dE5ZWWpiOE0xUGMxS2c5Ty9ML2JWQ3VDQlVIemhWTEpmNGRlUXFBNUhRTENV?=
 =?utf-8?B?UkNNbW1wYnpCVXBabHFRSTZNTHYzUDFTZVIzRGx5NDFuYjhjcGlxa2JVVURC?=
 =?utf-8?B?a29zZm5vaXJBT1l6RFhJSFhTd2JYVnhzWTFEcG9zbWROS28rYXJ4dlRuZEZW?=
 =?utf-8?B?TGhSUjg3VUhmLzhwK1cwU29RL0t3RmM5b3QrbzByd01SUGNaa1Qram1NZFl6?=
 =?utf-8?B?Y1NmTm1waFRnNFhCdEdjZzJlVGNZTENwc1htVEZKSytqcEM1bm1ZbGxMQ1E4?=
 =?utf-8?B?c1htRXBpeWRmWDB3WDE0c0NWMTNJMDBXd1M1NzVycTJiYXNYeW9ZU0dmWjR2?=
 =?utf-8?B?UEhobEhMUWtsbTlndjREM1RXU0lrRngzSkNyc3A3dWNNL3c0eVNFN2ZHR1JR?=
 =?utf-8?B?aWZoYThvV3N5L3EzVStwWGFsMC9KOWdPbW41dzkrSGV0b1lKUy9wcjlySFRD?=
 =?utf-8?B?V3IrcnJOUU51Vkk1c0d3ZWZnV0poMjFmay96VzdwYWpFMlExU051K3dvUElB?=
 =?utf-8?B?emh0WG5RMy9rQWJ4WVQ1aEUzTlBjd3MyQW9IWFcwclhkSGFBcmc0MUtTOHpB?=
 =?utf-8?B?QTJkRUh4WEFybUhFL3dmTlRlSWl6S1FGN2kzand1M0VwZCtUVHNIL2ZlQUQr?=
 =?utf-8?B?SFEzemllSzZFMEVqVmlkWTNWZVlPT2ZnL1ZrSVJiVEZ4ckdUM2RxeHJFUlZw?=
 =?utf-8?B?V29mdWlTaVRyamNZK05Wd3JFZ1U2dWJxVVBkVTZiM0JGYnhQb2NZRldYZWZw?=
 =?utf-8?B?dDJQS3p3bmZkUVA3ZVRBbkRtMTFBbDNvOWQ2dzRKdmM1VEVyeWFHSlhYWEd3?=
 =?utf-8?B?V2RtbjdIOGxmOWpWQUd4TmtaZ1RScTMrdm1Yckx5bFUraG43RzhpT0srNWtY?=
 =?utf-8?B?eWJkcWxkeTNuNzZUQ1Z1RFJ4VkhFWCtxSjVYNnhiUGdLM1ZyTTZheld3ZCtN?=
 =?utf-8?B?OXZUYm5FOURqT2VJYTFUOFBvRXJBUkdCTzlpeG5YSndwckhISDNJMnBZNFFS?=
 =?utf-8?B?dVhHdWtaeVZCQkVIWEtSeFIxODBNVFVzNm9SM2hvMk1FQjBjbDYwc3dCemFR?=
 =?utf-8?B?a1JjelF5VXl4KzFCcDVKVjk1UVgxa3pDb0hVbm9LRm5VSkgzQWpyb3o2T0Zn?=
 =?utf-8?Q?Dwp5NLvNIl3ZfqWtJ1BzDKLBfjj5XkD2F+4u4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91c68f12-bf01-4419-a596-08df5ff5d6a0
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:58.3295
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wVDhgwCUKdvMs9jek9mmIWqhDTPwPHpaF3mhcLm/BF1JtuhRbhcuymwIFtU3ZDaDSrZ5Pmj/dlPdcvqeifq7mTmfC2TNL9d1XFDqk6Yq2YnWJpCDz5yZtPtjQuTN/DQq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB674656

Core removal can resume a suspended VPU just to call shutdown_core,
which neither the i.MX8Q encoder nor the decoder implements.

Remove the unused hook and the runtime PM calls made for it.

Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/media/platform/amphion/vpu_core.c | 11 -----------
 drivers/media/platform/amphion/vpu_rpc.h  | 10 ----------
 2 files changed, 21 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index 2f7426fecb94..bfffe05701bf 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -124,11 +124,6 @@ static int vpu_core_boot(struct vpu_core *core, bool load)
 	return vpu_core_wait_boot_done(core);
 }
 
-static int vpu_core_shutdown(struct vpu_core *core)
-{
-	return vpu_iface_shutdown_core(core);
-}
-
 static int vpu_core_restore(struct vpu_core *core)
 {
 	int ret;
@@ -726,16 +721,10 @@ static void vpu_core_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct vpu_core *core = platform_get_drvdata(pdev);
-	int ret;
 
 	WARN_ON(!list_empty(&core->instances));
 
 	vpu_core_remove_dbgfs_file(core);
-	ret = pm_runtime_resume_and_get(dev);
-	WARN_ON(ret < 0);
-
-	vpu_core_shutdown(core);
-	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
 
 	vpu_core_unregister(core->parent, core);
diff --git a/drivers/media/platform/amphion/vpu_rpc.h b/drivers/media/platform/amphion/vpu_rpc.h
index 7eb6f01e6ab5..1e1684086343 100644
--- a/drivers/media/platform/amphion/vpu_rpc.h
+++ b/drivers/media/platform/amphion/vpu_rpc.h
@@ -45,7 +45,6 @@ struct vpu_iface_ops {
 	u32 (*get_data_size)(void);
 	int (*check_memory_region)(dma_addr_t base, dma_addr_t addr, u32 size);
 	int (*boot_core)(struct vpu_core *core);
-	int (*shutdown_core)(struct vpu_core *core);
 	int (*restore_core)(struct vpu_core *core);
 	int (*get_power_state)(struct vpu_core *core);
 	int (*on_firmware_loaded)(struct vpu_core *core);
@@ -153,15 +152,6 @@ static inline int vpu_iface_get_power_state(struct vpu_core *core)
 	return 1;
 }
 
-static inline int vpu_iface_shutdown_core(struct vpu_core *core)
-{
-	struct vpu_iface_ops *ops = vpu_core_get_iface(core);
-
-	if (ops && ops->shutdown_core)
-		return ops->shutdown_core(core);
-	return 0;
-}
-
 static inline int vpu_iface_restore_core(struct vpu_core *core)
 {
 	struct vpu_iface_ops *ops = vpu_core_get_iface(core);

-- 
2.54.0

