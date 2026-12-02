Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796200873;
	b=CaZHl3a6kI65HyeDVE58C603HoggTXbXG4YG4oiTnuNw5okxzVlnyJRDGa/WooSGLvjn
	 n0K/m37ImHPDZr3vdgD8pnHUPsvVT8KBmVxneQsBmUG+Amy/BXdtKvxJrHN9FYAP0Lg4K
	 MqqvZ00+tL5mDvJIUf7VTgtMhzCY47SyoGyh8c386RdafJ3nb9M6eFR6qOm1aXnwBybTu
	 J9vxfRBqZR6UvX1qMHTG4JBMpj66OWVfafODoUbl7ZyuMMGATOK6q4niIATN3tuV87jsO
	 /Xbyy/vWW+SAgwI3WYYG3IoWX/1aA74fEqTugNc4gE8ImAqIhIDavUFtDUgms0Zf6CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200873;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Disclaimer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zbU/WtPv38vvL0YOyUW+JEU6s3gRJOOBP4GAngtYyrs=;
	b=H4/Mr3KPx9MJcNFiRTW7+IwlceN/u9nJ2qs+wNVQpgIDVxG8PLkZwIDedDL+owEGNBHa
	 OKQya1ie+yXRpDcpNtoU2BwPiGTht9uIVi3fyWcBvmpEaAJ/uXxF/q09oewRXOouiW9r/
	 A8iwr0BkLioayCab13iEufi6I7mm7ZkXWvkaxTpDBiF4NKkkNyWFereB7x0nTWSQUh80k
	 UK1/eqH8xyRxWytf520cruERNgCbBLJfueysRuo0YYkc1v2DrNjVc53TWfLUgCGgESZ1L
	 e2IssVRcVGPrhkSijF2CkId3wUCQDBOL/w3SwFvFctwBSryTDJerR+YSqX1oljhAW7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=m8HpWlMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.28
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013028.outbound.protection.outlook.com [40.107.162.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A0B606A329
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 08:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A0B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=m8HpWlMo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OIBsrHgXmZvhfZi+UjL3X94s2OxKsIKmM2/fIWLqc2rfZYLZkSr8K4M8AktMPhhjwYaOmklzYLc5qoih2ElczEa9sHGI+g1HaIl68eIrNrQKwfEeR/dvHkiiWICsX3BUxkVDrvXJOR2TGLgSynlx41YY7dkqdHiqml0L6rJkJ8gLGwH4Y069tp4FhNQqJUXyOucg1m0V0OhBUi4XzzqlQVhbXSNuGkfm0wvltdq6eQyfgswGX9MvgUMdJ2O4BoXmcUN2tUlL+Ebz6bFEb2/xq7/htMjQCODCsys/mdnPRThTLxE9jKRBG/5SCnDMpnYMjKVgO2yrxGqUo48F+vbSBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zbU/WtPv38vvL0YOyUW+JEU6s3gRJOOBP4GAngtYyrs=;
 b=RkGXSW80j3bLBmNbyBNkTZWUY841oCUyYodrFtB3ZS1eqOZ5HCbJSVrR6qj45IWeJeddMl0PXnZj9dQou3UC53R6Sou3HGw67VqNP0RNHgjvC5tM7lT19QNcgv4Y0h1q/+3DxX4ox00rrnCck7xDp/pypmTvm0SCwDIPLjWdVD+pe1Lwq53NzFm83zuqAtrRIQFQqPiFn7X3sZieZEoVHF5KZxefKd5QzOlOyJKCNjwmboQco2b9Xef7Mk94fKkC6BZWKuCduG2ZIVkEXcvDZrSJ/13rh2SH2wWG3Sq0Fzc9Fy0XeNtu7o+2PiFgRqwjZXmwcD3Lwjjak5LUU/yltw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zbU/WtPv38vvL0YOyUW+JEU6s3gRJOOBP4GAngtYyrs=;
 b=m8HpWlMoqMNJDeCzgiUjuOqani837i7a5/C2QtBi0ICA75DnzI+ioWbtAELCFDbHR8fFgPoDIliC87pf8a3x9A8EIeQQuIs6I1dYDFNCYtKSVbBQjmSJ+ICf+ZaoMFZHXJtNXsNoaAn34/FONlRPjyMH8Uc0woeJtbgpw8kLFkJvGo5T7CSHUE/Rmd24sJ3W9tKEjIhYRioc1xwOknZhnTOr1gQq9cFoalI9yNlsSF0s0aO/BfSxmfxWw9Dha2LlzqlXAz9nW4D6kMYB5uFgSzIUZnq7LesS1sfbpYnfuIf0kTAnAB7Vjyoyfvz2hDFoq3w7LgrUse7rZyVeR7Ys6g==
Received: from PR1P264CA0176.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:344::17)
 by PAVPR10MB7139.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:313::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Wed, 2 Dec 2026
 08:40:57 +0000
Received: from MI3PEPF0000848E.eurprd03.prod.outlook.com
 (2603:10a6:102:344:cafe::5c) by PR1P264CA0176.outlook.office365.com
 (2603:10a6:102:344::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 08:40:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000848E.mail.protection.outlook.com (10.167.240.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 08:40:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 09:42:16 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:40:56 +0100
Date: Wed, 2 Dec 2026 09:40:41 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: Hans Verkuil <hverkuil+cisco@kernel.org>
CC: Lin Huiyi <xinghui79@qq.com>, <hugues.fruchet@foss.st.com>,
	<mchehab@kernel.org>, <mcoquelin.stm32@gmail.com>,
	<alexandre.torgue@foss.st.com>, <linux-media@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] media: stm32: dcmipp: pixelproc: Fix width limit for
 downsize block
Message-ID: <aw_Zic7hUki6iOWs@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <tencent_DD0D5C43E6880672BA8E753F24E7EB37CD06@qq.com>
 <e0f6627b-41ef-411b-b473-2b9eb21c0b9b@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <e0f6627b-41ef-411b-b473-2b9eb21c0b9b@kernel.org>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848E:EE_|PAVPR10MB7139:EE_
X-MS-Office365-Filtering-Correlation-Id: 86873c93-2846-4d4f-5791-08df504ffc54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	GDZqpN1iMv5XJUwIGJxRUGr+LWi0UC8No7tK+bB3GG29fmflttC9uHdwhmrDeaGNjVERwO+7jw+CpzOEi2f6IO7iN8Cn72QrVRy8HCkm7vLYgqq3Uzr5UrYWJfmBJOuM0JevCbOpLhbeq+LD7sLl1ME6YGOK60jHv6Mo8Xac4JzeEvlaD0etQ0GlW+QD6y1ygUDF4LfwcJGTaCLB0NMbsj+9P8rInZb4n8nWoB3IRkkAGbDQI4CRvN4jGGJl6//KL+0XQDhVXhqFzdnQHZ++uxtErldYCfcgI0YD1URRnYRamLdMpvuym6Ovogrcwfs9XG3EVzzZq/jb586R7sk2jWo6+AftOzs3uaLb90PVXBF6mmMy1TvuC19+x11cv9CsWe10yFplgP61vfWObiSYL/rsbZZZc4+vjVLYZa1yyZaycwAnrGtDnb0rGYKsIqAeuaQgxNUO7gx9EmhOWA0CbUkVC2TzQYlCmChNYSTykf55U1HT8ZOAhyx/KyJj+SHZITY13oSkJvLL9tJQgGn3JejA4SExSA9jyy47zbMJjtXbX79gNMDDZTohxVur4o89zajkts5vlmWg0BNbIDumORnYkq9UVjDZeH7yzju3NXPnYW/nDu8I0WWFNTS6xjTX/FpzXKHvUlwbGgbTKGm8VYoeOx4BpzzA8sqm/HybGeukTledaTa0SuUOcbLtor2uM1nFsErpkZPH+RRqWwFnwA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tGEvX9hIJTzqg+QSJgvOUF6thPR4l4JqfKBP3naOr2gjQYj4StheNILCiL8TbU6jFTI7HcJ/U6QCVniB6LBVubvRY3JXMy+9MlFZiwtulHVyopul9weht9BwHNOcj3bl5pb+RKaLDTq9InHPmvzoz+rMNz1uU415I3uMGD6aO2u08JAZ/Pch1snR6wBk5SZcmZzazchji72n/a2LhRO+v1znhPljRG7tRKO5qF2ym2DtxnGP80OM9Wbhhb5uHo+yA34UriIeaGmjT3fsAS0JvwFFQ+b2nE2rqgirlH4ooR87AUQXFL+anyiN7bf54HuODkF+u9MfBbaG6JcXsigkHP+ODdXQ1H/vXZw/WVEz4CyuAEoeAEXE2LScteN9biCN4Gm58u4b0F7nQ8Ep2HJWBpWqtVkYgztySJM5Re7q4+fjrkPfMEmpAjlzAegd5Z6r
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:40:57.5608
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86873c93-2846-4d4f-5791-08df504ffc54
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7139

Hi Hans,

On Tue, Dec 01, 2026 at 01:42:42PM +0100, Hans Verkuil wrote:
> Alain,
> 
> Can you review this? It sounds plausible, but someone with the datasheet should
> verify this.

Indeed, 4096 is too big for this field. However 4095 is also too big
since the maximum value is 4094. As a matter of fact I have a downstream
kernel commit fixing that and have in my todo to push it but just haven't
done it yet since I am currently focusing on preparation of the ISP
statistics and control block upstreaming.

Regards,
Alain

> 
> Regards,
> 
> 	Hans
> 
> On 29/11/2026 18:42, Lin Huiyi wrote:
> > The pixelproc subdev advertises a maximum width of
> > DCMIPP_FRAME_MAX_WIDTH (4096), but the downsize block target size
> > register DCMIPP_PxDSSZR stores the width in a 12-bit field
> > (GENMASK(11,0)) which can hold at most 4095. Composing a full
> > 4096-pixel wide stream therefore writes 4096 into the register,
> > setting bit 12 outside of the HSIZE field and leaving the field
> > itself at 0.
> > 
> > Clamp the pixelproc width to the largest value the field can
> > represent (4095).
> > 
> > Fixes: 239cf9e5fda1 ("media: stm32: dcmipp: pixelproc: addition of dcmipp-pixelproc subdev")
> > Signed-off-by: Lin Huiyi <xinghui79@qq.com>
> > ---
> >  .../platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c     | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
> > index 7d8e5f0863..779c898793 100644
> > --- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
> > +++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
> > @@ -455,8 +455,14 @@ dcmipp_pixelproc_adjust_fmt(struct dcmipp_pixelproc_device *pixelproc,
> >  	if (!vpix)
> >  		fmt->code = PIXELPROC_MEDIA_BUS_FMT_DEFAULT;
> >  
> > +	/*
> > +	 * The downsize target size register DCMIPP_PxDSSZR stores the
> > +	 * output width in a 12-bit field which can not hold
> > +	 * DCMIPP_FRAME_MAX_WIDTH, clamp the width to the largest value
> > +	 * the field can represent.
> > +	 */
> >  	fmt->width = clamp_t(u32, fmt->width, DCMIPP_FRAME_MIN_WIDTH,
> > -			     DCMIPP_FRAME_MAX_WIDTH);
> > +			     DCMIPP_PxDSSZR_HSIZE_MASK);
> >  	fmt->height = clamp_t(u32, fmt->height, DCMIPP_FRAME_MIN_HEIGHT,
> >  			      DCMIPP_FRAME_MAX_HEIGHT);
> >  
> 
