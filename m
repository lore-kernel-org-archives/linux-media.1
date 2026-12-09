Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823955;
	b=LhgAVc7Czc56bVjDQlFAf5T9cyfjbp09vACdeEhBV5B0q7aAN9ZBmP2uANRE5304+lVt
	 MyCPHbhQHvR0cUw50WF5N2N54WpND2pqDTiQWCdkTSqrcz2qIOzlGmPv18tS5VnIS47/E
	 6AGBx1jLfpMecD3fhu9qGy6cmobAiUQRD0VtUvxfuIB4EuXQdiKL7AdBh+HF+NwyC8Ox8
	 E5TvED6JzdGNMAvdF9OpI3BdBxjpiIEWprGTkRnhzwkTgsSL1+LOKOVDigJky11ibvQx0
	 Kg2plt215vmtvH+NJQRFII3oYZmbrSbi8mSPRHgxGiyrywazQ0QJozRk+c003EqA38g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823955;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=/mQE0o3Mcsjzy3d/wmaPPq1yDrlZLlFxQ6XHfBZtLkk=;
	b=QVc859cchD/xSS4DwfjlKaCTFjZe5bQ+oqsy451PSvWY64w+7t95YFprYu/5FGDRnaZH
	 20rlXEaCkGMfCXsgDodYiaiBMUcexp9vqYYHf0bAJeVCGlPc47LMrylMHx/c5zeO44I4v
	 mGWgkkS6YIofzhX5QRZAj3d3SOpQb4KbIvuBMk+G4TnG91TK2UT41uBeB2KihRgvcE1z4
	 qvgr062C6XMRQ0jDV+VbCoB7n+9xnsvNAb6U14DkRJMRluZ8/vPYWGYnsqi5d35DLJnXU
	 +Jj5/CbKiE/Jy2AlqQHQyIZ1Xvv23SwdYFjZvN3LemTIwxqNQm24rFy9IuZxSWtzDdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BoYwcwYD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.57
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011057.outbound.protection.outlook.com [40.107.74.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1738D606A32F;
	Wed,  9 Dec 2026 13:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1738D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BoYwcwYD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zDlcm8NJZ3t9d3BraCuITx5DsnDWEnZNHVSbfIToHBBCB1x5fHENjWjplH9zxf/ZdpxNS5E8Lcaymwm/naWjtHpeZ9eWjVFjI1RQUcbfgiaB6HnaXtddZZdsEs4o9rJgoeMbQzhZ8ordFYk+VTHp+jV8T9QHhjCcNOYvHkV26zYx2peaIYY+/qAKLJoeksvelD4z0V3jwcLxLfo/lManl3wl3otkT0tMqIiFVP1A3HTz9FEpwWsQ0mYE6kKJNIaPoOaLWSJ3ooSgxatEMWq8Fwb/+Ag5yHB8yHQ90SiXZz/pVkcl8eF7DooseFVwQ/5YRi5d6IoZlwta9ZKnlxqjoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/mQE0o3Mcsjzy3d/wmaPPq1yDrlZLlFxQ6XHfBZtLkk=;
 b=uaAlNN7h/N03rS4fd0jszLM81Wim19X+lAqibex4LvWVq81EUg52WcjcFGrxd9lioiSzATG3GP5Zntljhw+pYkqSOVljQFOvnfKpK3JlItF95c3tLFQgczHFvKV9+o8S7EVIzBX3gbz2vSDOpthMlUREsmgPjK/k/lJg5caiiDQh2Koz6JFJsb228YIuC2jQKp6/V4krHB67iuZseplc3Ni8RMAi+DuCIxMkQ3GZEtekuekL56U4c3zkltygMrgwL9AaBJzToOrBwwtrzxsG8A2buaSiO7x5J0pNpiSYHTRb7oRXI45gLqrhR3/xoOuPCerMjl3yv2AfhlABRyqFcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/mQE0o3Mcsjzy3d/wmaPPq1yDrlZLlFxQ6XHfBZtLkk=;
 b=BoYwcwYDweCiq2Nc/eTgtWukFh57rDcFu3y4YM3p61QJEuvdfdIW9RGk51RRGIO8APnrijIeR/MSUeg38nwEX8dBNMxPormoFEJuq8MJl39zYlXuyHjBeNsVnFAkE34aitkIgW12BxpvOyw74ZVtH5Wnk1ftpeI1fJiC1+m+KEw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYYPR01MB14021.jpnprd01.prod.outlook.com
 (2603:1096:405:214::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 13:45:50 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 13:45:44 +0000
Date: Wed, 9 Dec 2026 14:45:28 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH] media: rzg2l-cru: csi-2: Update RZ/G2L CSI-2 D-PHY
 timings
Message-ID: <axlbeCBd9IGVLW1u@tom-desktop>
References: <20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-v1-1-2259ac671aa3@renesas.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-v1-1-2259ac671aa3@renesas.com>
X-ClientProxiedBy: PAZP264CA0080.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:1fa::11) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYYPR01MB14021:EE_
X-MS-Office365-Filtering-Correlation-Id: b900fd14-3ec3-4fd3-8f4f-08df55fab8e2
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|52116014|1800799024|11063799006|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	J7hN4XbWI+IlkUOKWNRO0r7qPdSjkVaq78A3SBQPWsNOisayk1BgNrEzeBmRksb3wDI4oHRp+4c6pvPEH7L52N3Vr0PnFk1q2M8wL7QDtzSxAopWlbOslgTbMBgc4zIvGlzOGJInIDJ8LKJHeP+iM6hXwoNPZNhrr21BmhwTroI3EhfQua59dnp70q7cWNyAuaBRVf6JMFfgXmUto4Z3hc7M+zqZkLkQTxrCoh/Esb55eCBnhaV+9v5xmpzlDwc/pW//7ug19WKKVE4NOC/SFsmACSVdWggGUdC4nRaerjsIBc5+jNUtUGLR7WiYpWsAGWvhv0aGpOHHkH5k4ahFErBArvP20CBG5iGdn7i+jNANv2QOK9l+W4IDtj6vI/dg8n0a/dzBNyVsYHAYdaM5kzCw8bjsY2KW4Ldp7kxZ4/6GKuxTHqTvWpvyDEiqDkDqNb1p4AIFO4dsGFKk64AVHzeKi7lvl4+IhXi4PPkjDJuvNI5p9jLXt0Ev7TU5c1m5IczlbHPQg3dUdGLWrk9eCMm5bUhIEcHLaUuAPWXwExT2N0KwCj/Uqq+/UZNZcQ6FkMZuDa0DlSHdgMpR6Hjby3Y+M4Qw4s/wVphBkspp26QAyAqd8AuJy8vwaD1+Mt0BNhcB4v6hfifcfe/pBVuzXxHK3vKBShjMjH2Ul7k5Z6flCJlLwtRrEnBKakdve9jBMaXNAq0Ary5YFm/DemJtHDgtyKPG7o2i6YMN1ZvXxXA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(52116014)(1800799024)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tLIkgBn6Kn9cBr3aRUPAC6Zpb7O7k5TIOxj700x/tvDSdt54wa2Or9SbBE5J?=
 =?us-ascii?Q?mHP113tbSp9ALKb3hzQYe85wZzsk1a+bxilM0i1OzI/O1+4V/C56xAanNnLV?=
 =?us-ascii?Q?3iR/kEmTCo91wVC87kIViDGMhd492268MSuaNeavlqGmrDuD/RvVwu12TgRR?=
 =?us-ascii?Q?F7k1tbVNkHrs4lS9lQdCY8UAOzcZYxSlTuiR7DWhHpahFZDnh8xou6000hOG?=
 =?us-ascii?Q?9ktOj9WwWrBc44wAIL71BBRTQc+cFeDot8PtFYbkL4J4UvcdU2XBk+YgEazk?=
 =?us-ascii?Q?EbAlX4rDEBCcEUR0zE7SbmhSLyiTBiIimksH+kOQshfCQGKK2Pcqefw2X35w?=
 =?us-ascii?Q?RuwqhB2GrfoYLbzyTA2BhUfyzpT7j8C+d75J4DVst+utBs8SnJ6acJxTR1Gw?=
 =?us-ascii?Q?LkAeh0gg6pab3YRpq+/dyhxp4daZ8liE2iMSxlDRk/QlqpYwcgH92imZg0WC?=
 =?us-ascii?Q?E1oM6u5kI56cyJmT1BYfUnC5xaOEBX47I9ipEeRB56mnDJiJx9oY1LS+my7o?=
 =?us-ascii?Q?NO9z3Kjc/rYnK1yG3wfQ1GKZ1kdcPyjhQT1Q2y1XtBg+I+nzS+XEPLzbojC6?=
 =?us-ascii?Q?xWTKIe9tMVTRRIDwYLAHwx2Z1Z71mp08AS+/46TcyH10mGWvydhtwcTgirAA?=
 =?us-ascii?Q?C82ijdCSY+QzHMu7mnTem80RTgo2JK4Id48zb2/lVJCPH9awQoLOwY+3hTc+?=
 =?us-ascii?Q?MUY2OZC2JwCj+k9C49bvxeXWtkMewM5YgLiHpR+Y86kd51kHrr9Tg2pWg0mr?=
 =?us-ascii?Q?hs4ogzpjDLUbKCwu9DRFZOdhYmGQ/gLDIZ66kKKFiI8nP/QofV10wZV1iXOD?=
 =?us-ascii?Q?sycGzJ29K4dWOcfaLuPelRJ4WsInhcCi1oFobAkI4p13j3BqJqxkdR2Jciyy?=
 =?us-ascii?Q?N27VxDXxn663Bksjt30U/t4prb/ooWmWYaxdJJTmZrny1bWD3aqq0MCJm0zB?=
 =?us-ascii?Q?ABv8zpXIkth6lmTDZuF0H1u0L2MHy7xSh1kZbepfl+z8jBDWQxsLAARnTLpg?=
 =?us-ascii?Q?vKTehHy2mwbhK2lxxtt4HW1Ti0gysnSoSJf30ysu+aUwzbNZdmP/qcZH4+8m?=
 =?us-ascii?Q?uxO5E2HYB78HhyUgJPJiWCnjWnNaf2P/FbhzJ2ahoDOCWsjWo/XZlE1jfmmH?=
 =?us-ascii?Q?MQLnAhYU68yAK7sgiJcWuds9MbQT+Hg0XLfevXrmzLJY7/KC0kaEQGxXSWmd?=
 =?us-ascii?Q?bTUoBbwRx3P41L1Hes215iY5/7l8OX1eqhmDkaXX+AmL+DMSdYXQEXXGalWU?=
 =?us-ascii?Q?Cf5jFBNgyC8xFtgmVMcNlfEpiUqxoB6R8Oc0XhtUbRUXQ/MvJcp0HvYJNquO?=
 =?us-ascii?Q?pejWqtoDnPy8OsZugYjnTubDBGZciZloeyObM7jvfaYqHUebjB05LXIRzI2B?=
 =?us-ascii?Q?P9MxzndwS0Jmtm1BWK2/ayilr5hC2b/IOhoz8RAAzBWomF2tm4MF/XgLsCyp?=
 =?us-ascii?Q?WpHclMTfDCpuWRI62b9+L9w+DfZ00CSOkLDsZUqqK2MJK4QE1SoWAGkQ8y5N?=
 =?us-ascii?Q?O0k4bj1hxand0ofXtOmj69UQwKYmR58bb1NEEZ0Y4ifjDxDCJQAP5hyWf1eo?=
 =?us-ascii?Q?UKhGFazB5C5IQ+8Rn19lWNlxDDiAwUR4e0JTyevseVzc6FU7Vo6UFasBj6rk?=
 =?us-ascii?Q?6cNyOeBjwYkBs/Hd3IRmvm6Pf5+vjNHUa0IosOU/0+ehNUd2TNL3OMgJTMHE?=
 =?us-ascii?Q?t/rzi+NfczPrYmyiM3vBlhEMvCtfEtVeva/JNHTHw/V+wA1EP0/s+yyqU/7F?=
 =?us-ascii?Q?uAOPaH0X7wMdh3hUYbVgh06KO5gutCOhxbQzf41Oh/WauUbwuhFb?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b900fd14-3ec3-4fd3-8f4f-08df55fab8e2
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:45:44.5500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D3Gateu0mvXcBnBrPcO//9Usv2xMPAuruEPcqSUaQaWb+I6IyVfnYz+XOJLMFermINuPb2wqCgOYPGgCw0Dgg9cxQR1DwEPlnp2zb7TjjMpuMtH+U1ZU2IWKG4mVATEY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB14021

Hi Diogo,
Thanks for your patch.

On Wed, Dec 09, 2026 at 12:06:29PM +0000, Diogo Ivo wrote:
> The latest version of the hardware manual for RZ/G2L (Rev 1.50),
> RZ/V2L (Rev 1.50) and RZ/G2UL (Rev 1.40) all specify the same updated
> values in Table 35.7 of Section 35.1.6.10 for the D-PHY Timing values.
> Update the code accordingly.
> 

Reviewed-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Thanks, Tommaso

> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 69 +++++++++++++++-------
>  1 file changed, 48 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> index 64650dafb22a..ffa2f138cbac 100644
> --- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> +++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
> @@ -172,49 +172,76 @@ static const struct rzv2h_csi2_s_hssettlectl rzv2h_s_hssettlectl[] = {
>  
>  static const struct rzg2l_csi2_timings rzg2l_csi2_global_timings[] = {
>  	{
> -		.max_hsfreq = 80,
> +		.max_hsfreq = 100,
>  		.t_init = 79801,
>  		.tclk_miss = 4,
> -		.tclk_settle = 23,
> -		.ths_settle = 31,
> -		.tclk_prepare = 10,
> -		.ths_prepare = 19,
> +		.tclk_settle = 18,
> +		.ths_settle = 19,
> +		.tclk_prepare = 14,
> +		.ths_prepare = 18,
>  	},
>  	{
> -		.max_hsfreq = 125,
> +		.max_hsfreq = 130,
>  		.t_init = 79801,
>  		.tclk_miss = 4,
> -		.tclk_settle = 23,
> -		.ths_settle = 28,
> -		.tclk_prepare = 10,
> -		.ths_prepare = 19,
> +		.tclk_settle = 18,
> +		.ths_settle = 17,
> +		.tclk_prepare = 14,
> +		.ths_prepare = 16,
>  	},
>  	{
> -		.max_hsfreq = 250,
> +		.max_hsfreq = 200,
>  		.t_init = 79801,
>  		.tclk_miss = 4,
> -		.tclk_settle = 23,
> -		.ths_settle = 22,
> -		.tclk_prepare = 10,
> -		.ths_prepare = 16,
> +		.tclk_settle = 18,
> +		.ths_settle = 16,
> +		.tclk_prepare = 14,
> +		.ths_prepare = 14,
>  	},
>  	{
> -		.max_hsfreq = 360,
> +		.max_hsfreq = 300,
>  		.t_init = 79801,
>  		.tclk_miss = 4,
>  		.tclk_settle = 18,
> -		.ths_settle = 19,
> -		.tclk_prepare = 10,
> +		.ths_settle = 15,
> +		.tclk_prepare = 14,
> +		.ths_prepare = 12,
> +	},
> +	{
> +		.max_hsfreq = 400,
> +		.t_init = 79801,
> +		.tclk_miss = 4,
> +		.tclk_settle = 18,
> +		.ths_settle = 14,
> +		.tclk_prepare = 14,
> +		.ths_prepare = 11,
> +	},
> +	{
> +		.max_hsfreq = 700,
> +		.t_init = 79801,
> +		.tclk_miss = 4,
> +		.tclk_settle = 18,
> +		.ths_settle = 14,
> +		.tclk_prepare = 14,
>  		.ths_prepare = 10,
>  	},
> +	{
> +		.max_hsfreq = 1100,
> +		.t_init = 79801,
> +		.tclk_miss = 4,
> +		.tclk_settle = 18,
> +		.ths_settle = 13,
> +		.tclk_prepare = 14,
> +		.ths_prepare = 9,
> +	},
>  	{
>  		.max_hsfreq = 1500,
>  		.t_init = 79801,
>  		.tclk_miss = 4,
>  		.tclk_settle = 18,
> -		.ths_settle = 18,
> -		.tclk_prepare = 10,
> -		.ths_prepare = 10,
> +		.ths_settle = 12,
> +		.tclk_prepare = 14,
> +		.ths_prepare = 9,
>  	},
>  };
>  
> 
> ---
> base-commit: aad93774f39bea4ee00b68b379249152f24c3f85
> change-id: 20261209-divo-ssgrlpcsrc-2954-cru-g2l-timings-160df8815887
> 
> Best regards,
> --  
> Diogo Ivo <diogo.ivo.sx@renesas.com>
> 
