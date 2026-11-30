Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030684;
	b=wiDovIkTT/zQ2IafaAcabn6KwIV8HmtvmwBJnRudhuHtlQ+XoqaeDJWw1lZyNa9P58pG
	 sdOL/bvVZuvYVxcjtDnOxRX0YR4RyXxbD7sRTC+/D+es3yrUBuSwReEcEVmeQe5ReZqgy
	 2Fb9i9tPZ+i5jo0Bg/fmvfwevZXOb1rEWMCmRj+Uo/xewNWQRCqXY3MYlOH2A2rlOiAOh
	 PeUSI9lJOwBvKtpa8ki2LBhe7kq3Z7W5jfK1QxXPlCyY+rO7nmTrwo7o4VFCx/di6cJJZ
	 26IZOQRm75p0wNRBRIwwrk4cx6XC43150HSBeDJ5iSr1tnD1GWEeJ98WAhiG7aVes3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030684;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=TFbGtQ/PBaohoZs3rr850KLbK1uzWY06gheCojqilw8=;
	b=nFZ3FeL3SL9Q7maozZ9w7Ed7AugYiEr1SPqy8vVGIUPQDTnPJUSk0IKQwZ1ekgHtFvtA
	 BSMuPkHgbyNjsBdkrJRZt3xHkv9xcmQvzrPccG8Nn6hPOlDBoM9T2/UXokAUO3x1KwEaF
	 xqpxb0fmAjQS4XwouOebBHxQuEqw1a24EJ285Fdn+dM+qI8/CeARPHIVAGPhmtGLDjhXt
	 GXSlva/1DBwHBWoOpghw9yUTuTzFGY48qlyPTYAWMgVCgKYvgKGyFTnWSfsgit3/yPScr
	 BVgpD9KDcfzVeZrkTOg1PigPQ5HbxkDovLc4NfdW3ELsvg/a68ccmVMthmlCbmH7JmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LRFNhz2p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013024.outbound.protection.outlook.com [52.101.72.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9C2606A327
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LRFNhz2p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y5Hz5JXMym2Z+Tr23LwbZFjgDxqv6eDc8eiGDGSQmeVJLtc+m4YdGpDDz7XbKagkGYEVcN3aG4+uwVEx1aJtuONqQTwrma+S1a6Dj+4xZTUVsR/ICnXmTJbhG5e0LxAMcdK2m1lrxZbaTBQjUQE//vZri53Oe9k/yaviJhd4KDxSz5WgjQUx5H8Mhfiq6RLXDikY+6DCPAOTb7dl001j2BbNkmqJOBltCrxP/jkLKa65g+E6N5qq8UktPCYmmAQtPnlUDFj2JGgtR2VEqxwzsRu8CHRXjiWmoxUmAE55oN4+2rJskDSTrqOPdaj1F17SlXlI9OZqxgiI6oeXmNtGoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TFbGtQ/PBaohoZs3rr850KLbK1uzWY06gheCojqilw8=;
 b=JBgi7sn4VMmkZUhI9yEBozIAl09/cyRFAFrsaWHixCd6bcs9vutcJnS1Y0skD5gjWIPc/r2ZKJ3a88eARbjdfMVqWy5UyIFRAuiQstoV9U5YK7cRReHTw+FAsKYIy28uK+0z+Cj70VSMDZiaOzndF/v3UxMSozAP8pbHH343rP1yN0+ooywCt4SWHBXwKvJhGU1DXlrACX9aA/MNDocYedHVCbl1mfcn8I2flXvMcJE3xthD7GDy9X6r1AqBom/C2HYCHFV8APujQ6wgi/KzunDh6RJmZcC3T5UHWn8PGAriqam6QCCflxOUbSEl8J+FQ211z2qBeNiarqN1sPNy/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TFbGtQ/PBaohoZs3rr850KLbK1uzWY06gheCojqilw8=;
 b=LRFNhz2pcIOT/kB55XJcMjGUqR9On2qKnEVM+q78ZHaKxPt87/XLJWbiz+z/FsvtEbpvgzydFa/I19AdJNM6Zca4x45cr1f+roZSh2LdJI4mqVidwIUSLV2U9Uu/YdnWZS/fYtrV7algtfnZdrMvxoIUtcMmye9tF3nrQEbhJiIaghwOyLzDYmFwWb/XHDk22Pqe2y2SRg9VrcALgld3gZdd2MpZkydFuf+ui2iF1uuHrhNcLx32OM4e7Tm4nO5j9hSeZ2PkyXCxhIDi/aL7ANAul6WX9ObtTuIGg468ilyJHR58iQa1ps0xlO/IcgKA4QOfHutJIALUJFhDHEeKbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by GV1PR04MB10678.eurprd04.prod.outlook.com (2603:10a6:150:201::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:24:40 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:24:40 +0000
Date: Mon, 30 Nov 2026 18:24:30 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: ming.qian@nxp.com, eagle.zhou@nxp.com, mchehab@kernel.org, 
	hverkuil@kernel.org, shijie.qin@nxp.com, linux-media@vger.kernel.org
Subject: Re: [PATCH] media: amphion: Fix shared memory mapping leaks
Message-ID: <aw1AntJ6hY-D2hrL@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261130084237.2371200-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130084237.2371200-1-haoxiang_li2024@163.com>
X-ClientProxiedBy: SI3PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:295::16) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|GV1PR04MB10678:EE_
X-MS-Office365-Filtering-Correlation-Id: d9aeee28-0a05-4a1a-1e6c-08df4ec3c236
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	k16kbkrgKu63dDlrl4t9ooLvWC68kLZQsPzcsqlUeurDYEIbqHfRJe3N5iZX0CjDfAY83wn3r61xrnkBAP17KPiGMnIT9h99odejg5x8aN5RGlPbFDTBgQ2TvM3joc28zThpLiYS1le+wxzekvfGUe3ulRSXaywqfJPsct3StHlX4wkbSphJ1eYscHoQR4A3fcv9x5aHEuCVdgjOAqCFZuW6qlijp3C8uF7In2imDS6CSGIc0jsCIBv8BAg526aeGdO4DEdIOuhqSxnml1YmcteCCKif46J6SrpEmsrAudD7dWd87gtlwvuqQaMcq0/ed+5qbVRPrcPP/YgNs52/A56u+Jnti7ynn6/iJxLHzqeUD2Tb76lYMuHGEORhALOh0IPG84ZrJQEf3TJ20h4pUo3cloRFq22Y4Z3xdg8+YII/bqnCS49kvSdC2NgDaLamhjt2ZJ1YNw36UHEFPB0o24TnHkgB/FN3OB3ufZ3DKdcH2pbBDq6Rd/4mQiiVs6HBOG1tH3D1oCavO7tBXKboEYXnPMDuNRswGEwZGk859o2/D8cobef5D5w/t1f76vbw4l8LLbSKvdAoF66sAOW1iKjas1aZB3KH66w7vompVVi+jAIXByab1Ad4N8dF+520xhEqcr3obqbU0V1Wyx5P6uqoSrxMlGyPEWxU6DXqAn8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB7PR04MB4698.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AO2oZCR87u94jekve7WpbzZpGGSskXlLf4yU3v2YF8uSe75aGbs7RxcTWklp?=
 =?us-ascii?Q?VOl9W8fLexwQxo+N05ouUO0CdB+usY9RsWIg4V0tHLBb4nNOUtisuzpQXFWf?=
 =?us-ascii?Q?9pONaiUXgy9kTMle/uhWJJH0g1bBxtesdwt3AS7D+w6ZSF1iycrQ9HMCLPT0?=
 =?us-ascii?Q?CEUdykt+slA6FMtyPOQ/r8a0JagY4QSuRUALkU0IYInZPaappYx/Dz/r0bdD?=
 =?us-ascii?Q?PLqZrIXjEelDj3jVY3jdmeCGzQYtjTsr8VZ59wiWk/obRIBrvm/UWbbifC/Y?=
 =?us-ascii?Q?I+aixvvFXqtqHc9ygcxWaW5Mf2hR32E8/OJZjueQK3C+NQivzTYYqaIYeu0t?=
 =?us-ascii?Q?Z302MWicrXVjp7lHAmE5bdFm6aQSmXqrvzop14B9WqvDRNpJQYLR7UaNM9DB?=
 =?us-ascii?Q?IKYvDkHlIFiHEf9VYqsLbfk9r+CThoprJGL9iJVeaJfVDmNW+8T8yN4RvDb3?=
 =?us-ascii?Q?T4dNxw4R4yrabO451XdOPc/4bda36OcDfeLX+yeoAMbKzJ1M2RLz1TeKG73V?=
 =?us-ascii?Q?zK9bUY9pXOnMb894KKdICAKmvbftHdIK/n2JZQKokPssYh8rh4MDLF426Wg9?=
 =?us-ascii?Q?RDK/bxfK9jIsRrDHHvmyCHxEsMZPuYQ3qJqfQi65+ctsRkZVnGYs4NCvnARy?=
 =?us-ascii?Q?GfjslIj82EbXiUecS7mnxoPrM9/UDuK/lA7hf+H0DLdvyqIUq1BJiGjfbyER?=
 =?us-ascii?Q?Prdyy2gcpURij+iEusseajBOt9KQCNCjOfnGcDdEfPposMUc2E15ZuvtDzce?=
 =?us-ascii?Q?inkS/dbQkoxO+8N0XNB7M1UinH/NNjJg8Hu0keM9+02Di/bR7a+nnTDqtFHX?=
 =?us-ascii?Q?+5D4/8qpcceFTRIdOgIuh5BxMEoFW5Zat67FZjMV1qd1aQedn7MKg7T8jHJ5?=
 =?us-ascii?Q?aMRsTVQtjVRsvUCQaxSprsptylo8OcBnVdZyoX31aviw5RkAEaZURD4XGBv5?=
 =?us-ascii?Q?232oetLnHY5ui4GAOq6gSI2eVnP2VGSdXxI6AQZF8I/PyXCqdb6dAqoB+JSA?=
 =?us-ascii?Q?3EkSnjtwJyKiB3hm92N3QPVhDRGfJfBroMNY7V+Ku45onEpTn2bvC3gElZJI?=
 =?us-ascii?Q?PtKRJCGaFUj68TA545Y72wPQufa5+tG+ws8M7id8xDYyJpdKMN4Xux0sGHhj?=
 =?us-ascii?Q?C6gBnketyfsKIqYh7ZdWUB1MWbPyj/dYfjD6pPjuxSBuG2sloddWv8L/wNH5?=
 =?us-ascii?Q?WMh2EwZr73XaHcTzli4/Wl/x4XFndmA2a87GRJS9tLyitU5iICHVMW4NgQmP?=
 =?us-ascii?Q?ymxYjw8Qga7BkABZTnoIeZxQjzj6LFKYXLR1LqIlKV9v1I5e/WbSyY+DmZ0+?=
 =?us-ascii?Q?zRYIKdGqC4xQcahbsKMqYJSkO5eofAUZxQk6YBRSRguKAHyXKFIfA81bu4US?=
 =?us-ascii?Q?upi22S5I0FGCuhnRt6JbIT3/qiPa9OQKG+POw4kCThDtAZ5VSbZTKrgWrpoQ?=
 =?us-ascii?Q?atFJ6lT9IkyApf42ydwIrkk/OJe36eA1aaThfcL/nhqq9UuksHZA/cYptKcU?=
 =?us-ascii?Q?lpzcj2DCJ6L9Xl0yj60XlrtL29xenX09Ti0NaF0Bigz0NEfveXGgwzgemuur?=
 =?us-ascii?Q?FSrNazFO7SP22BL7AG3Y94PsF+8+DZweuZ0C8TjaYjK2KQw7uzzxulZOmY9I?=
 =?us-ascii?Q?B7XfOxNveMHAI/mtzzEHFvdscjxQ6h8sT5iV+9dv2XdlespiyL+O9C6Wo01i?=
 =?us-ascii?Q?+D0uS9O28Og7Y7q72bUdM/yGr1VsvTd6niQGQLf5h6scZNy4MrCieRJFpLcb?=
 =?us-ascii?Q?saEVY/8+7WT6m8bTIQqVdSiVXFwE7EhTFIszy/lyrk3EINg5BQVW?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9aeee28-0a05-4a1a-1e6c-08df4ec3c236
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:24:39.9794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FXKGkY+wSnDH4vvnOPHBT6OneqgJuaqjiAIivi08R/lZme/lq0uHhEHkD0xEyKCaM6mR1s3Sz16D8meumIMAKbNZ+0zu9EZ0sfei26OblMO+5QyynkM6uCjx2jegSUVh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10678

On Mon, Nov 30, 2026 at 04:42:37PM +0800, Haoxiang Li wrote:
> vpu_core_parse_dt() maps the firmware and RPC memory using
> memremap() without checking the return values. In addition,
> these mappings are not released if the memory region check
> or subsequent probe operations fail.
> 
> Use devm_memremap() to manage both mappings automatically
> and check the return values. Remove the manual unmapping
> from vpu_core_remove() to avoid double unmapping.
> 
> Fixes: 9f599f351e86 ("media: amphion: add vpu core driver")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Ming Qian <ming.qian@oss.nxp.com>

> ---
>  drivers/media/platform/amphion/vpu_core.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> index fc66569426d1..b54fd76e03b4 100644
> --- a/drivers/media/platform/amphion/vpu_core.c
> +++ b/drivers/media/platform/amphion/vpu_core.c
> @@ -567,8 +567,16 @@ static int vpu_core_parse_dt(struct vpu_core *core, struct device_node *np)
>  		return -EINVAL;
>  	}
>  
> -	core->fw.virt = memremap(core->fw.phys, core->fw.length, MEMREMAP_WC);
> -	core->rpc.virt = memremap(core->rpc.phys, core->rpc.length, MEMREMAP_WC);
> +	core->fw.virt = devm_memremap(core->dev, core->fw.phys,
> +				      core->fw.length, MEMREMAP_WC);
> +	if (IS_ERR(core->fw.virt))
> +		return PTR_ERR(core->fw.virt);
> +
> +	core->rpc.virt = devm_memremap(core->dev, core->rpc.phys,
> +				       core->rpc.length, MEMREMAP_WC);
> +	if (IS_ERR(core->rpc.virt))
> +		return PTR_ERR(core->rpc.virt);
> +
>  	memset(core->rpc.virt, 0, core->rpc.length);
>  
>  	ret = vpu_iface_check_memory_region(core, core->rpc.phys, core->rpc.length);
> @@ -706,8 +714,6 @@ static void vpu_core_remove(struct platform_device *pdev)
>  	pm_runtime_disable(dev);
>  
>  	vpu_core_unregister(core->parent, core);
> -	memunmap(core->fw.virt);
> -	memunmap(core->rpc.virt);
>  	mutex_destroy(&core->lock);
>  	mutex_destroy(&core->cmd_lock);
>  }
> -- 
> 2.25.1
> 
> 
