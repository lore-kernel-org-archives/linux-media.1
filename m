Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796327578;
	b=5Gp901Bs7nBx0AoxZxwKK4v3kMdis1wbFb/ilBkLnixl07B9VEfwZCt9Dd13Byey9Fik
	 NfK4Em2oDRLNbPsydWfRgk+b41BN0bgo7W5e3URWeVUdtQ3sN1PClbf7B1gFM2A/LpQiM
	 7QL4UmWJz8fBU3JP6Jseh6zzUFI/CSPZzPYRfdbcm32Wm0B+jyBJCm4IBtarvVMeB13ha
	 KqYWajDqhW1K7qYpkJCald1h97IUigc2pRvwpq2Ut6dgVe556Ya7sC/jAZrGiu6BzdJkM
	 M3uFLRqZSMSUGrywwzAs9REeh4JbpC5Rt+A6db5Z4yuWDZFqBxfqiMMsBvfvu/L6mig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327578;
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
	bh=KzPq6OD5NQhCmXuJF37CVm4L0XJQA4KSqHDvPJxd8bY=;
	b=KpKl9vAWp5k2vcoe8/tjvdvXpl3SB8Ss8bkcIfWEPdmevr3g1lV95ZpoPizr31rqKs4r
	 xXjySas0MIEXBBki8Iix/RfK0G18apASnWu+b2PqMDmYRm4dg3nHwlqngFBEZs5j0XRcj
	 pzPXMkvCz1ccjIbV0kTdtgTShUQtOisxo6g3dD3+LHCJbb3lyHKOLHNaHQfZBeH5KzH1p
	 q6WfoO7+TisYzeJxGGbCg2ZqkRzwxqP3GJ7umMv5dF410G7CNsSlP4mhm5qDsQe2MdEyJ
	 EWZdr39RnwKqJ0ZDyd0RbR4naPQ1mwg2pZCg5Kq9cgZu4ZhKGDqyDFFOFRAri6dGyZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="TaO/h1ef";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.54
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010054.outbound.protection.outlook.com [52.101.69.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4745606A322;
	Thu,  3 Dec 2026 19:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4745606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TaO/h1ef
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dqad/bOHqVKITiLVkGLyCgv8hezUF+owxqBsN6gW8BPgs2fW0Hv2pI1qHJx4Xa+xXIbe78HnzRz7boYp8BEuzqNsR+2rUE6o/SvJc0+wWJkyCv0d+bpUtPt5XwEfYxG0iGIZz4rJn3c9GXag7hHOENM28P3vZrIkJGDDVOfX8muEO2GJUAgSv90Bqjtd3nw3oh3/0iU7WO8Sx9KpEMGLFuxqh5ou+2/kVDRYMttiVoISrXincTrPvR/N8BBdElVPVjU/85mnMMQ+UprIxmfoUOs43zFfRCO91OXBFdxZ3FaQk1CitiNS2tqDU3TVD7AFrsGvpTMkTGBYdaXE9TWQsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KzPq6OD5NQhCmXuJF37CVm4L0XJQA4KSqHDvPJxd8bY=;
 b=Qal8a9A8MRiRyd1vhX3TYx8+pF8e17atGRKx2QRvJhdWp7BwaSdFCLpAfru5/mGLXY3nqoQjFDMIpfsaVeuSWzsUx2YxX7NW3joLmtSBzgVB4Rh3Bg6uzaN36u7O9WIc1wQrRe1boMZ98a+e8ByCnMyYKzo/HCDushXt1ObcMT6XLojWjIgpL1tXS8O10bucAGKZh6LLww73mKftogB+KyrQ0kLPtlfKBfIQw2A4WqExGEeKpJJzRRU7WzTBDNOeg79F5+7f7GS4jx8cQGKs1lbHqO6Svh/+aPBmm9YCIQKtui7cuDdwlqeZ4MvJ3OmZ0vRa7Ys4Dvoc+qghC0KSjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=illinois.edu smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KzPq6OD5NQhCmXuJF37CVm4L0XJQA4KSqHDvPJxd8bY=;
 b=TaO/h1efpQwriCaDQkczNwYuM7U2nvu7QWqczR5nZw1WTznn/2mZnN1VgKWbSYishwYY1F89HsAh5FHoQhIz61bMbS1JOhzHYAOannEUi+uX0eybT55/0T64I5qYvRwqRFTS4r2YKEhG/PDlmW9Ft5poyY7IcGIILYqozfULu13+rPKviDAWV9OTjwWdMgjr8YdYR1jxbOvWcrqCoIrYfI+uiazTwIglLz07U7kiilpdyCDJOsSrYIUgV0q7j93AILIo+pjWzvy6K98QB3GjMi/kNSxiN6MJ8vRE4FrmzhQotCnNBZ35/lqs/UtPTiW/j3SNCpHXDAuFQ/fPnUsqLw==
Received: from AS8P250CA0004.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:330::9)
 by AS1PR10MB5625.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:478::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 19:52:52 +0000
Received: from ZR1PEPF0000E464.eurprd04.prod.outlook.com
 (2603:10a6:20b:330:cafe::87) by AS8P250CA0004.outlook.office365.com
 (2603:10a6:20b:330::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Thu, 3
 Dec 2026 19:52:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E464.mail.protection.outlook.com (10.167.241.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 19:52:52 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 20:53:58 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 20:52:51 +0100
Date: Thu, 3 Dec 2026 20:52:44 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: <weidongw@illinois.edu>
CC: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil
	<hverkuil@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	"Alexandre Torgue" <alexandre.torgue@foss.st.com>,
	<linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] media: stm32: csi: add missing SBGGR 10/12/14 bit formats
Message-ID: <axHIjG7E8Rnuhtsk@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <20261202-kbug-l1928-v1-1-29f5428e8cd4@illinois.edu>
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
In-Reply-To: <20261202-kbug-l1928-v1-1-29f5428e8cd4@illinois.edu>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E464:EE_|AS1PR10MB5625:EE_
X-MS-Office365-Filtering-Correlation-Id: 689f414b-9dda-4a5e-bccb-08df5177040c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|56012099006|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|10067099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	/xdH4Z766+z3+BQqrGKAQtL3HUynj/Mpu9Hsg+rZF7Y6OSWa0Sv9K216FRt+5ZdyQZYfm47ANiGSuMyZw0bYkWCNeDkSWolM1p8WFyT7fbTnnVdOhwhChlXRpO6sQiL9xXTpN0JxlFzDE9+LJ7yLkctLcR1ekd82SCp4OvRI86FvRLLX1mZzoXJhwBjHc+x56PkHoX5XDQ1dqTNVVJNis0cLwicpgZhMQQxQz9JgjmxRuZNtjcRxWoxqfhmUTEVxmrAVVYe53WNHK4epNG81QrU+eONjv96E7xxlKWu8QW4EguOCPFzBPDSqCY9PIOe1hwUXhWvRuI1S0aW1oG5qWKHk0Klx0acfH8VAXw6ty2XFJsYDCuLeEx5xNSO0dqIn6Iq4ufLuMF1OwNpxI8zz/bPOmD4ob30WS0orn7spMeQFLWkXdC6vGf1ALBDcaQAY0S9i0/Y4JSTnOCPj9JKxTtNu4rOgJ/bjQyzSYWGxnw+QBPweKPzIndu4l8NmY90rk/IKtU+76wRDM13I+tulmUiOOSQtBFpXhIuwXNrEZ/KYLrohl1uHkz+rZv8hbs0DXVsPFfWXO4V1lsuCv+ORCYcUTZYOr4hoDr2C9S5e0CjN/S8aH1pGTGufntVATf432sBF4PMgH76x/0kQ1B/22DVN09Bafu6fhWNqfvuXc02ZVtAQ04NXNqmxXP63uBvkqAZ9CY5+vi9u+QH//EFnwA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(10067099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WnCveK8KYxtejj54Dcbm7QrPuX1BB8ZanDdLLfaahiX71PLgqBNCZrY51JWvTMevY+8KKF3RFDGFdqwoDRO3KBW9oYTrY/bwQ4AmWxwoW5maDc8so/1/f7v9qQOoBYr8bRPAyDCMTFgdVeLdCnkgDf95PQvrlfMKtlAjYDxe90SZTmpfyNMQteUm7HO+yLjwBrzVFmzgNSUIvWJvdodX+aJeauNw6s0rpSuOUHfv28exBhw3aec1/TAqctm92SgowtnN9EodSzsUjwHIfLQdaNhWS3FTU4BuJktSg+EEWltZyG1q1nb0knVTO+GqhbPAXALKObSJch4wa20+yMivDUNsFIB5PNDsjNLmiFb2CPbZHUwspQCG0K8Q9M5BcEeTfmHmeH4AL/dCNoxpYQyEMdGSOUVi15ickiskByuQxasFnWU/1hVjdXNJGM6m0XNV
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:52:52.0451
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 689f414b-9dda-4a5e-bccb-08df5177040c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E464.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5625

Hi,

thanks for this patch.

On Wed, Dec 02, 2026 at 08:24:05PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> The stm32_csi_formats[] table lists SRGGB10_1X10, SRGGB12_1X12 and
> SRGGB14_1X14 twice each, as both the first and the last entry of the
> 10, 12 and 14 bit Bayer groups, while the SBGGR variants are absent.
> The 8 bit group correctly starts with SBGGR8_1X8.
> 
> As a result the SBGGR 10, 12 and 14 bit media bus codes are not
> enumerated, and stm32_csi_set_pad_format() replaces them with the
> default format since they are not found in the table, so a sensor
> producing such formats cannot be used with the CSI.
> 
> Replace the first SRGGB entry of each group with the SBGGR one.
> 
> Found by a static analysis tool.
> 
> The fix and this changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Fixes: dcb0f4c16be5 ("media: stm32: csi: addition of the STM32 CSI driver")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>

Regards,
Alain


> ---
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/media/platform/st/stm32/stm32-csi.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/media/platform/st/stm32/stm32-csi.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
> index e71142634a17..e7e8b9f22a33 100644
> --- a/drivers/media/platform/st/stm32/stm32-csi.c
> +++ b/drivers/media/platform/st/stm32/stm32-csi.c
> @@ -228,17 +228,17 @@ static const struct stm32_csi_fmts stm32_csi_formats[] = {
>  	FMT_MBUS_DT_DTFMT_BPP(SGRBG8_1X8, RAW8, BPP8, 8),
>  	FMT_MBUS_DT_DTFMT_BPP(SRGGB8_1X8, RAW8, BPP8, 8),
>  	/* 10 bit */
> -	FMT_MBUS_DT_DTFMT_BPP(SRGGB10_1X10, RAW10, BPP10, 10),
> +	FMT_MBUS_DT_DTFMT_BPP(SBGGR10_1X10, RAW10, BPP10, 10),
>  	FMT_MBUS_DT_DTFMT_BPP(SGBRG10_1X10, RAW10, BPP10, 10),
>  	FMT_MBUS_DT_DTFMT_BPP(SGRBG10_1X10, RAW10, BPP10, 10),
>  	FMT_MBUS_DT_DTFMT_BPP(SRGGB10_1X10, RAW10, BPP10, 10),
>  	/* 12 bit */
> -	FMT_MBUS_DT_DTFMT_BPP(SRGGB12_1X12, RAW12, BPP12, 12),
> +	FMT_MBUS_DT_DTFMT_BPP(SBGGR12_1X12, RAW12, BPP12, 12),
>  	FMT_MBUS_DT_DTFMT_BPP(SGBRG12_1X12, RAW12, BPP12, 12),
>  	FMT_MBUS_DT_DTFMT_BPP(SGRBG12_1X12, RAW12, BPP12, 12),
>  	FMT_MBUS_DT_DTFMT_BPP(SRGGB12_1X12, RAW12, BPP12, 12),
>  	/* 14 bit */
> -	FMT_MBUS_DT_DTFMT_BPP(SRGGB14_1X14, RAW14, BPP14, 14),
> +	FMT_MBUS_DT_DTFMT_BPP(SBGGR14_1X14, RAW14, BPP14, 14),
>  	FMT_MBUS_DT_DTFMT_BPP(SGBRG14_1X14, RAW14, BPP14, 14),
>  	FMT_MBUS_DT_DTFMT_BPP(SGRBG14_1X14, RAW14, BPP14, 14),
>  	FMT_MBUS_DT_DTFMT_BPP(SRGGB14_1X14, RAW14, BPP14, 14),
> 
> ---
> base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
> change-id: 20261202-kbug-l1928-03ab5c3db9a5
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 
