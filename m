Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372894;
	b=g6xANbcipQmDxYbwdwjlfO+2Q077O9W4HK06K8WvtggUafdjCjSCgE5JEtxXUCR+yCcj
	 KqofDFhVt7EIWoQ15bOvsLBbLHHfUbuVpy4Y1IbK3BTHcRjIDScrgmGaGe0eAJYgRcTbO
	 WVg2vV7DYYfQ2OB9Z3IRmQP8JP4jXid2/Vat/FLFpBYrueTw/z0AARLUuclwbn1KPmXGP
	 7VbXlfWULHbr+AYpjnNaPZ7no+WPObThjcyy/L6nTygdRrvWL7mxoG/o7LBeU3WV06DLc
	 0ASfYs7k28K97SKkhT32UbcINdc1n29xDSv0aT4x7Eec8vKeeLYoIC1wiTw7BSg7Ivg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372894;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kqNCyqTVyUPDGySCSfYolSjC+c+IZwuHnPAziE0AqJ8=;
	b=nFoqCTRg83x2iHRObP+pH+tpnPD5ie9IyNT5Eyiu9Eo6Sn4OuZ2rfOEoUwQ3lEBPrLT/
	 3wRRcD7Ml9w8WDzJG9gzgFuF8aRfvKmwX3Ur5kbzm5OiYfZyDQn9ne9HCQaQrXBRSyGNa
	 j2PMKIASRnXK04M3Ye6+89+JVzOyTNJIAPa60h8nitpvj9jYXuXA8N4gLMvjWJt3fUkQ6
	 HuqXMxlpDfIcndDBJly/VZtRySqomYW5tg9PUdhUQCeo/DoH1L/ii3bBnwqjNjdFcZtDB
	 qanYNwSM7cnvDpisrGGF88466cnPAyQGaRw2EptTPBhQTcsPbcpfN00jzAM1m0AxLqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LX5A9iYS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.44
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011044.outbound.protection.outlook.com [40.107.130.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A478606A32D;
	Fri,  4 Dec 2026 08:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A478606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LX5A9iYS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ymW+vHk8Br7GGJ6UJ3yR4nZBaXiXTNTE5DA+HgeMerJ5/kLFrW9UYVI/13FenIZfB1aphHesHeC304kFDQrJuzXHjg119zALOCuKf/KhwN7Koza/jKgiEsPLf9rKJJZilCmAAg+qU0Rpgeh8JpS/uXDcScOPZ1XF+CgWejLf8pxqXlEajgXiVWkH7jLfx9NxkcBsGEa9J7rEaYCayAdIXu7TmYAnvh2JLWiM3tNuAyvYUdBiqbqHNOa8iixQiqN7qHix9p/J0HFmXG8tKpCegA9gJGRGdRlkSu8PxoEFQL1ITYc3TavwYECf+lsaDWPDr+iYzgAnR2u/6v9h/PzTEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kqNCyqTVyUPDGySCSfYolSjC+c+IZwuHnPAziE0AqJ8=;
 b=xkLjv6Pt0PrM6ET0hnGcxMkYWSYhOEFjya+8pkOjU22XIe39eRjPQtpPViRWjugxfdRwZPF7EdQd47TuSVGWeQnyNMcJpEDp4Bq3iAOAQ2UeEWRl79Qkhte35wMYyrdfPsr+HcNC5V/RSb1xwl2rYDQTHhlU5WNWSUKO5Ly+hESmbZ12V4FyfveVxhS0Bb4hTx3JeAkXJf8HQA+VTYvL13XOrBCR5XlxGJL/DcbC/bXA78yy8Zk/WmCYuMQzt5mZC0w466nwMtMwvY21E+uieY4+e+wyZ5WYTU8eC+0P0kOxsBWy8md0Cksh7uwgWSJKkHZ4OsX9GyUWIEvFAA7axA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kqNCyqTVyUPDGySCSfYolSjC+c+IZwuHnPAziE0AqJ8=;
 b=LX5A9iYS2EKcuams3shbFJR4so0v0QbceIOnPvp/Wrk4z9Iasl6WjDiuuc1y4nwCva5Dj3ewQ0bT6LEs15j2jFSL+IgM/lbOydzNj++CcLPWqMDqlhzj5QmZm3DCNb+4j0+kIb80oMXmgbgNudHweNJq6hE0szzW5asA3HARwcoSCJCpUfD9/SdClfj5dpljHGLj1jhc7DmpRTDuAqAS0PLTs4xPI3ky2Amma8X3k9xk1AFZfsvmVDZKXR/hVDmNyoOgzIkIC7zh+QfgHrSQP4EN+psNvTOu5Kfqg7ZxW2/ggWFQtU9KDSWQOV/SxYlewia0+4UpsqeRvk/LIo5tKg==
Received: from DU7P250CA0029.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:54f::18)
 by AM0PR10MB3555.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:157::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 08:28:10 +0000
Received: from DB1PEPF000509E7.eurprd03.prod.outlook.com
 (2603:10a6:10:54f:cafe::60) by DU7P250CA0029.outlook.office365.com
 (2603:10a6:10:54f::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:28:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E7.mail.protection.outlook.com (10.167.242.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:28:09 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:29:28 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:28:07 +0100
Message-ID: <d812c075-1ca7-4bbf-85dc-f996024f38b7@foss.st.com>
Date: Fri, 4 Dec 2026 09:28:06 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: defconfig: enable STM32 camera drivers
 (CSI/DCMIPP)
To: Alain Volmat <alain.volmat@foss.st.com>, Hugues Fruchet
	<hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261127-stm32-enable-arm64-csi-dcmi-dcmipp-v2-1-07e837968466@foss.st.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261127-stm32-enable-arm64-csi-dcmi-dcmipp-v2-1-07e837968466@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E7:EE_|AM0PR10MB3555:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d01e794-56a4-4f80-a23e-08df51e087a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|23010399003|376014|36860700016|30052699003|22082099003|18002099003|13003099007|261009223027099003|56012099006|11063799006|261022105027099003|10067099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	BzNAYR1RdYnUU4/++l+Xcp5D5fGlr8JG7J2bn7B7mrgfWnhl6DsMwEnXsZuCI8KTqqzVEc0DYbMQNNpTIfCXwwQt7vyxcGMCuQOSw7n63aJK7Vvw+VaIrc0j/uqisRZVG7/R0UvgCV6yYBLzcJH8JSV3lKQVCJ6bTTjYy/NYlQ3X4CzzYMiCxBdD9B8RGVeYX6dD9SPjRYkSCwVjpuEA/9zLKL7amH25PCRLiDFtWQxUpnViYdkJB11Xal1eHc3TXODtS+MyUH5keUNzBDdbFKPpcqu4RFQUlUoY9D9FTp3CO08NzW3z3YAUjFXaOzRxWjI2UxLcRT9HaWSo6hSORcHd+a71VTBcc+GF1RAoBkj+7KRSB9GXUQZkt72vg8ers4xRGXbbE0ifK+SotF51i4J8TpZfVymxAdUWyogp/7rJa+w15YJ5uRR4GaYGQglbc7U3qRAN1Z+PjfSodSI5x36aWytZLOnXNhbuW8s00rjbjlPPeV9j78YzujJDHS+0s6R02HF54ZwjlMbjnxM4u9sBBAVWAtFjoys2skXzFX/gRuLHgUGPp/qGCus52UbKwBEA4NE8H0iVzTecCNTnngBwEq+KXAz/2EFiKzzi25vYtGzCG2j1bqSm/ub9GLtIm9scNcCKv2txWKMXJSbtpQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(23010399003)(376014)(36860700016)(30052699003)(22082099003)(18002099003)(13003099007)(261009223027099003)(56012099006)(11063799006)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kXzabOXQg5UPLQ19dX+OMFbJZ5PiL4LCEwQPENCt1Wz8p6zGLyaYUdw9ZsbNFWpfK4oCMJy13sozqz8EhchjMsqQqY4vID2+gWJddO2GwaKLwse8uGwzK+ukfZ2xzDZtg5kwLOlgFznEVa/YFKbTk9v/5IY+TKv6K4t8me+/pQYKgjkoBVIRQ1kJlXO/H95BtOaMyqC8TzyAlyv5T3Kp8yqgL26UD2xwrVZaC4SaD9WJOxwjyXtgmAMkMecQI4S7C/cx9CogY/4GNyMHrpTf9+surfJdgj//OP5WrINVwgXTU5fDxtGiDkRcRWPf4fo8f5dXH3KVuPAwPQ9M8NS9wNiBdNTQDpKq5Q5Elk4TZstWzgN0HlzmcNd62H6TZ3Ks63qS09Kp6BMmkynO4aS5EtQ9/kLj8YwfSTDRrtneT3jG0vgEYwbO+6MWFt3f5D1K
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:28:09.9116
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d01e794-56a4-4f80-a23e-08df51e087a7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E7.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3555

Hi Alain

On 11/27/26 09:47, Alain Volmat wrote:
> Enable STM32 camera drivers (CSI and DCMIPP) as modules being
> used on stm32mp2x based boards such as stm32mp257f-dk and
> stm32mp257f-ev1.
> 
> Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
> ---
> Changes in v2:
> - Update commit log to mention boards
> - Only enable CSI and DCMIPP
> - Link to v1: https://patch.msgid.link/20261126-stm32-enable-arm64-csi-dcmi-dcmipp-v1-1-da9aba5785e8@foss.st.com
> ---
>   arch/arm64/configs/defconfig | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 7b4985b29b21c..608eb9fc51d70 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -958,6 +958,8 @@ CONFIG_VIDEO_ROCKCHIP_CIF=m
>   CONFIG_VIDEO_SAMSUNG_EXYNOS_GSC=m
>   CONFIG_VIDEO_SAMSUNG_S5P_JPEG=m
>   CONFIG_VIDEO_SAMSUNG_S5P_MFC=m
> +CONFIG_VIDEO_STM32_CSI=m
> +CONFIG_VIDEO_STM32_DCMIPP=m
>   CONFIG_VIDEO_SUN6I_CSI=m
>   CONFIG_VIDEO_SYNOPSYS_HDMIRX=m
>   CONFIG_VIDEO_SYNOPSYS_HDMIRX_LOAD_DEFAULT_EDID=y
> 
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261126-stm32-enable-arm64-csi-dcmi-dcmipp-7d75bf750221
> 
> Best regards,
> --
> Alain Volmat <alain.volmat@foss.st.com>
> 

Applied on stm32-next.

Merci.

Alex
