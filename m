Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797304092;
	b=U1WffMjXujw/Ia4/uEjJGepi7+IQeZG0umNZhOezkoHPhGWwLhBNUUsYDLRQAxWFEz4o
	 1eGRmi2x2woykLXL/ettuWjb2Ctn/yGJJ6yYRqtp9lXAPNwWEGMGb3RHBIKRfMz0z0Tj6
	 AThFmrIGsttu8GLJQLdvyQoXQuKpvI8QwNbtnzRHAWYUhCZ+Y2NxAYPjLlxPadws5JzOB
	 2AXQL3NLBp6kR1RvTUzwOpTSVO7jtcFo1qjZVN5dzG0bA6LTlATTADMyyOqv3OviSqEqk
	 MgBii0P4eTfZoNs8NMXcx94IQ3eVVpwugzox5ONFGEXffq2+NQZ2HH+6L6boslMr0EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304092;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=wWrDcWa8DPEWmIad/AZYMmZy5o30ugvdC2Iulaat0tc=;
	b=KVIuR/9Csvu22pXxUom61Cbq2LKnLPt5+5fYepBKYfwrHFVCNzEMEeepq0kImeJqOFsp
	 8cUQyEpWp5RYHsPAXEykJbTY6nUSZt1a/Vg7x7hZghDcFiPHxaYmeeoxKR1rqwolEGraI
	 yZTPYW6vLWC3dFN37LlYqdne8cgeKWGtzq5gLN7UWptv83b6u5zSyyZ5ZH/RepSGGVckU
	 rkkrUgsz8zXrcE1F8pLmI3sBte8A3HkEvOFh0cJ1rHUAK6tLiV32fD70SVB1Dx1CG5cQy
	 alLX3PJQDBGOvOpglv07S8JOA0JqUOdBcKnKzvXyU3RCFP3exja4SqJPyv9FI6Y/55w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UNPClQgI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.46
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013046.outbound.protection.outlook.com [52.101.72.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFC2606A327;
	Tue, 15 Dec 2026 03:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UNPClQgI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KQiUL8hTRl1z8UdXJWbckR7RrjYQ/CoZVVWqD8pXoB6xrAw0ObEXebR0lUHIw77wNzBVAhfVVrA646pz6jXWOsHpl50fyBGLjdUv+UZ9h/Ao6KaAH3e4UTFCsK0a/G66VBbniQ4/xvtyKNihr7PYViZAIVqL6CvM8emkz0J2bk3+jaKpqfKTdJIPrGLK9xKUurXw0P2U46LwMloGKTEUMRbcxkGpNyiGRa7Yc6F5FC8kzLEJNrkcPsc4ytv8DCyI05vZq7x8M4eLU3u2cjsvtH8trl8wUCkAKWUq2Hg5BmS0bYnJGF/XzzFFzbNSD34uMb3/orM8XHdMgUqV0uX8Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wWrDcWa8DPEWmIad/AZYMmZy5o30ugvdC2Iulaat0tc=;
 b=aTtAPzL7c7JqG5QWKXDFrIe7xWL7f9mi1lGrU2iUE/prWHIIgWWKtYH5GKue2Z1wS5/S2J9Y/nrixCUJaClfzKU+J4ZN1kh3PJa2pRQqw18+nJTq6kbteuMNBeyY+4lkaehEAZuMyVLvg9nGYxyDyIXXaxJjsqRHAYHTpGcLbRmU6Jh3UOd6LXQ4aueGxUiXU201xUBur41GQwBmRZ2Q+hQ62IhgYqF/ByE1iRj8b1hD487ahzCJnAbnLG5yNW4gtH8iA4p24n5zb1LEjmJ+mJCS4E3ooOBL3ysA4aogEIP3BwDmwc3cNugxDJTLlO7c0w7z7aLPFGWMrNb7tQ4Mlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wWrDcWa8DPEWmIad/AZYMmZy5o30ugvdC2Iulaat0tc=;
 b=UNPClQgInqNaB+Bag3LDNYaDRXTwJakZjBLzGAfSEm3f4TzmiS8AmhAEMFMujS9aYS/PRwQnMujhmN/Z+w/kqEeaIR+Z9Dk+8anpg95RiSX5RsK2cH1YJp9/r9pvDtF8++ETHQOL7qMDsKAPpl4I42RKYeJNryTUkRVQMeyzCgl6yMuyEe8r9p1koNDcku+vVCMmPYDeb3/rs4FZzlapPs1DzsMB/GuaV8vO5ibqZhXzKP03cAokDDGc+nvvdtUxOJM49RON2sthA88M+y7pWB5l6eLLvKDswFIOsidTpBYIjUFGzTb3HoJJpRTO+rH3OPLsxMm4GGu5gnMYtnVHiQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by PAXPR04MB8391.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 03:08:07 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 03:08:06 +0000
Date: Tue, 15 Dec 2026 12:07:55 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Cc: Ming Qian <ming.qian@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Shijie Qin <shijie.qin@nxp.com>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Zijie Zhao <zzjas98@gmail.com>
Subject: Re: [PATCH] media: amphion: Limit the bytesperline requested by user
 space
Message-ID: <ayCu8l3fT0WZbnRO@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261214-kbug-l2267-v1-1-88d59aabb8f1@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-kbug-l2267-v1-1-88d59aabb8f1@gmail.com>
X-ClientProxiedBy: SI1PR02CA0022.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::16) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|PAXPR04MB8391:EE_
X-MS-PublicTrafficType: Email
client-request-id: ef577d40-cf6f-4f92-8343-6b659ed981ef
request-id: 2e92172a-3b15-48b8-b06e-08df5a58a3ea
X-MS-Office365-Filtering-Correlation-Id: 2e92172a-3b15-48b8-b06e-08df5a58a3ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|1800799024|56012099006|11063799006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261022115727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HQGolyvfDsbTMmYWTUH3XVafa5sDn3ETfHyD9RFW0LY17JxAQZhl9q1Xoi5zDvW3970qKQ81WdleFm88apBYDmEirx/a9eWJoskpZ82MnkotDJvQ1xlDFX9SgGzYmV3kXH29xfQ7X14EIJAabYPmBkJG0HHYFf6JOBrYf7pP5i8WI0f7NxLsU0fHN2bvmlQFnBjQZ/YoVZ/LAWhGOTnHp0OIFVGJdq9sbpp9ynKJio/sjFoEQlMZY4N5tsvDW/YrkPMa07Fywxh1Qag5GdMbLluvgCsccf7m+ukLYozlk4QEWIiKFa8GoAtZPn+mcTknHJgX41TwnUdP+c7QwoN57oUqvbbLCAXSl62uBLh9OYoGENhP/4jdFhe2AQCHJiwBRPUGVuqECDSxWTvry3F6cKynuCKgTUgozQgSyx6Qa3m6ENF+rP4IoDDoFn5mDqX6lmdUW8eFvGzW+2XMtvCA3vLohgl5S/kHGRr6X4Ztupgv/CxQkS177+VPmg7CdJVeiUBzf2LIFf3aOJKwW/ZwfyBxjk5qwMd9FrTXRkDlA8wSUGlCD6qtYpGX8xZT3ShHcDeBJKNlkwxuSnmnlPdGbdQ8myGmiZ188Gwp9Q5XAYNEG8ZVXlSGuevgEEPQrdeGt/atdh5Svlc8FV7GqHM/D5yYKrQrVuZA04Tekkcnsaw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022115727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1hi9e5CTHnbnGMHEvzuJdv2al+XfF6LHXONKbvB4rlvwelkQAmbwLourlfCl?=
 =?us-ascii?Q?c2l6ug63BBvbEwsmE6CKrbHU1sB2zcRg4AhWCAxAbqqCr8V3cBjKJJzAFzry?=
 =?us-ascii?Q?FlmcSeCqsbnDBDsV7Jmn0acU/6pfgCb6aI9uew1PZvWMm0ESgQXjUUNKu+gZ?=
 =?us-ascii?Q?8xN0e3oIhEkoTPEUoHRb4lneA5JXT5g5Uy4yCBX+XVVTYaKr1WIXKIqaMb4H?=
 =?us-ascii?Q?gT/Pr8SkVi/ORk34tX05wAhjmgYzGw97y7j4zXLY6lbpyW8xAmWoRq3B9pxA?=
 =?us-ascii?Q?QqBOhoiF1op+9JSMJlK4qjs6nXQtIOKpz0Fd8BwVFnpa6Gt24wO7NUDMZ+bH?=
 =?us-ascii?Q?sezz1ZqtVQTCAZHXNnVfeKBCcWiuKMhequYJQ1ewiVgE/7FH5mquSiQRljhN?=
 =?us-ascii?Q?YUVq77R4MOaR5oqrpRvv2fSQ+Qa5N2609vhafyAW/9CNGCf0yDG8XNVWbhBC?=
 =?us-ascii?Q?j0de0nhsnrCPUYfsHwryPh1DAMfMrqQYGGVtm/OVO4n42YHNp6DiHvN9nB16?=
 =?us-ascii?Q?vZ9MnrJCFJfyE55jlghK/0ENGQRCXzp0QYMeh41JzA5K3S59Vy5gYE2wMUmy?=
 =?us-ascii?Q?9/iU+mHTmhAvl8zwFz1WlfC1oChBWo2rHiNSPqL+TlFUzydZyPWy5MfJcZ8T?=
 =?us-ascii?Q?UFcikrAToolIUOth8egGuYWVob7euWsK+frDy60FcuGI45wvPna4WEoFCJA1?=
 =?us-ascii?Q?q57QRniRO+SUtqqrHyQNij1zdQ0I6DxlSSYVZze9CYDIe4fgE2fTZrb8cTxh?=
 =?us-ascii?Q?tpWtsJJUZFx3AV8Y/7JRCRMLpCYvyd81zEl2hY9+LpSsKt2Js+15h/DS+Iz4?=
 =?us-ascii?Q?H/o/hMUzqkWQ3pf7Z4guz/v+wjiN1srzQgFZdW4MkdG3kQndMzxh/vk/eFcL?=
 =?us-ascii?Q?dNXq6PaTsmIlzftUtfnCtdBMk66M49Ep5rk56h4qHmKc+tiFYOhYTMAm7GoR?=
 =?us-ascii?Q?rq8GPBRHo4c2TCs9RmOtBYsaIiWPHRidYGn2/34GXrQEYim0eFh7nhFM0PRd?=
 =?us-ascii?Q?PX4ECdZtR60sbgaroEfSecWvmDe2pV018LHgqc1l1aXK5ncVSxqOAuEqYoZt?=
 =?us-ascii?Q?ZmoSZTrrkdJxC35rFQr1IY2ZlSgiXkq2v1dN+8e+YeyyUzezPrZpNX5Yl7mk?=
 =?us-ascii?Q?QIwJmcJOEQ+oedLMfrn5mRkflBZ5ft9kw9n64jvT/4PhdqG/vBU1VSmNyKjz?=
 =?us-ascii?Q?rAlffUyhuTldzce70ZUOLB+0mcTA1ppA5rFTsq0+pjFB2WlJf9kEE89yhlwt?=
 =?us-ascii?Q?+ExlfQCaVTvbrER/aHeCWPAsmpZn/WrcdxbZ5W//hStOkpoRxhPf0ME/BN0X?=
 =?us-ascii?Q?7wJWMed+QouQsx6TyB65IET3DU2DAtHkt2o51L2vfCBnUZ5PlM4oN3ZRYIms?=
 =?us-ascii?Q?27sg01c2+Se8cZLgDJ52T7nLjFHmuvpIEz7cSkg2v2RUyBS/5i08/4Z/9WJt?=
 =?us-ascii?Q?8bnFXpuChd08SbOzfqZ+qkyPS623s5Cgx5pMXkAuu5eZ+3Utkn0ISWGXRbPM?=
 =?us-ascii?Q?hQX9TAeuCNTc4HQHdRmT6i0dN4jbC9ABvWgBMJgXDilxgFimhOxbFYpiOqHr?=
 =?us-ascii?Q?nlOj57S4HsI8fJblFV1VTYRthjs9kKW/q/DloGi+NaJPTcZXxBEM4iV2s/gs?=
 =?us-ascii?Q?qSjUFaWQmzO0GNIYhm97GB75sbbZiY902X8+7fDrhbDevgWBLXjt+f9sqSrj?=
 =?us-ascii?Q?Gvu5JdaehauCnq6mwyNiW9Z1gUjfgJykQKPwwNsWA8vfMMptgrtAkCIsp0rm?=
 =?us-ascii?Q?JxlIGdNrpjWS/ZBOAvuLBB5V5ajktu1y+dBm3xa2J4OcorJ7jc6Y?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e92172a-3b15-48b8-b06e-08df5a58a3ea
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:08:06.8074
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nrTiCb5OgtKulSefIFEX3LPWTPOeaw2HXY3EuontLQiG6zYcZhSRqLI4NO0+nJyso0VlJHWaFqmUGzJhePukpmELMYIEVWY9WfLbleQmPuh9mw2By16c8Tz5jrC4+hmg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8391

On Mon, Dec 14, 2026 at 08:13:04PM -0600, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> vpu_calc_fmt_bytesperline() takes bytesperline from user space without
> an upper limit, and the plane size helpers multiply it by the height in
> u32. A large value makes the product wrap, so sizeimage and the vb2
> buffers end up much smaller than the stride implies, while the encoder
> still passes that stride to the firmware as src_stride.
> 
> Limit bytesperline to 64K, which is well above what the largest
> supported width needs and keeps the plane sizes within u32.
> 
> Found by a static analysis tool.
> 
> Fixes: 3cd084519c6f ("media: amphion: add vpu v4l2 m2m support")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Reviewed-by: Ming Qian <ming.qian@oss.nxp.com>

> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/media/platform/amphion/vpu_v4l2.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/media/platform/amphion/vpu_v4l2.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/amphion/vpu_v4l2.c b/drivers/media/platform/amphion/vpu_v4l2.c
> index 7cccc994fc50..2fb462a0b685 100644
> --- a/drivers/media/platform/amphion/vpu_v4l2.c
> +++ b/drivers/media/platform/amphion/vpu_v4l2.c
> @@ -24,6 +24,9 @@
>  #include "vpu_msgs.h"
>  #include "vpu_helpers.h"
>  
> +/* Keeps the plane size calculation within u32 for all supported heights */
> +#define VPU_MAX_BYTESPERLINE	SZ_64K
> +
>  static char *vpu_type_name(u32 type)
>  {
>  	return V4L2_TYPE_IS_OUTPUT(type) ? "output" : "capture";
> @@ -172,7 +175,8 @@ static int vpu_calc_fmt_bytesperline(struct v4l2_format *f, struct vpu_format *f
>  	}
>  	if (pixmp->num_planes == fmt->comp_planes) {
>  		for (i = 0; i < fmt->comp_planes; i++)
> -			fmt->bytesperline[i] = pixmp->plane_fmt[i].bytesperline;
> +			fmt->bytesperline[i] = min(pixmp->plane_fmt[i].bytesperline,
> +						   VPU_MAX_BYTESPERLINE);
>  		return 0;
>  	}
>  	if (pixmp->num_planes > 1)
> @@ -182,7 +186,8 @@ static int vpu_calc_fmt_bytesperline(struct v4l2_format *f, struct vpu_format *f
>  	 * so the bytesperline of luma and chroma should be same
>  	 */
>  	for (i = 0; i < fmt->comp_planes; i++)
> -		fmt->bytesperline[i] = pixmp->plane_fmt[0].bytesperline;
> +		fmt->bytesperline[i] = min(pixmp->plane_fmt[0].bytesperline,
> +					   VPU_MAX_BYTESPERLINE);
>  
>  	return 0;
>  }
> 
> ---
> base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
> change-id: 20261214-kbug-l2267-3ad0c87583c6
> 
> Best regards,
> --  
> Zijie Zhao <zzjas98@gmail.com>
> 
> 
> 
