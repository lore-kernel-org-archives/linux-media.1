Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370291;
	b=rQZqMHwh93QgSg3IOfnxXBQ72jCLd19Rk9KE3xMfDkDNg60hbi5ErZHmDyRh0J1qQtKS
	 MrWLQk3R4JF7GPPlMUrqdtFqkWer/amx1hC/I+1h/AofddPYk9//1Ja4/RwzYZQlhL9be
	 AHxVfuS9XCCP90Eyl7M0p8DiD6+Us33DPczavBV3gcI+A48iQq/XZbONbdSJS/RLleJUM
	 lFK1sxBW1u4eFPy/khFHpT2KJCp/QISVZpdE3JzFUbnOsvB6sAjtPQ9T0OJopNWH4QLr+
	 XTAPk37u3DAnyv5TcNrCCikCFDhevpi/Xw/vOYNQS0X3jDe+F7gOUkEABq47GVlkwWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
	b=ldk8+y9OM4+Fzhjse6KmgVtCYbEpZ/QWZsqx0vDrRKRlv7eJGbkvIQuHx7xyFBIQpMyG
	 TGwmhqDyAc6Spzd4AiN9zvUjp/fmb9PsbAWoqhIkZPtTR7YjpdH0jH6/J2QR/VGeEeot+
	 a5jPjJnFt/htBu++Vr015tqS/NybIEBMb+rJyi7XtcAdn93AKR3WnjacxbnnRpk52Udsu
	 S7zeEA1JWQJStAGaA+nErfLWbFt7DbVbQJr4N2elk+WMIWWLKjIBgSgHpdqET7bbjpnrh
	 H4N30OJSzofEZ47frCcQthjaM+cF9HBkdGWcwDXoOPDQGQGcRVTd+HKbtJDrKBPJNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuTM8NgP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dClurBsh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882DD606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 07:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuTM8NgP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dClurBsh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Hq3p1688304
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 07:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=; b=KuTM8NgPeBNbIYXo
	u65s5FiGnKj0OJ1ict/+ns5zJ3XEjwQjnn/nhANS+TGKHHLDvAKOGQ/FYNslAC8C
	DGPIaHjEBgwYrq/bWMg7DW34W0d1YN6va/9msfggnsbox3DSlZOYwDGwyzGEILbQ
	BCBlc2KGpAeG8kADLjmQ3q8gsMI8rx3liP66TWdW8CfVqrXIsSOuUihohZP5hCNg
	EPtjA5pBppaZQi4KLPj1bxlG7ezS93tZG80mhq4Fiw4YQzWr4fedGRkCjvHwLHkb
	tjTy939rH1akdG6MYzex+XUTHxpgf/S16ZcH3GgcLcNdpJ9IRFfxQDvPuYkSaxKo
	kde8CA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xrdwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 07:44:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495af07676so82962685a.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370289; x=1796975089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
        b=dClurBshx5gmR07YnXsDs3p97b2ixewy71a7U54cBQcsZJzx7HfhApTWbRFmiIy1F5
         DqSQ03F5cPQPILUJ33ZkDiqr1LrpF5/oCVi09Akp6oy1Ak6crJQX+Mw0r8n55isNOCrx
         QVJi480Nj0iPrF3pmwg5JuglIuSJdjAIpshAvyj+W3jD3oAuFOKjvjUyHd/W0MQvU6tk
         Hem4I6kf3wLeLXmQmU1BghyBHtbvFVd7WbVfJdNfES68mN6YyBLYIAzQExNLunvNMY1O
         6f9/2IfxSgR0Mr1wDhv14a4UkG/qk237pTHXLAbI0SX3PotI2jnsrKu/DGP1AfVP/lfw
         KgQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370289; x=1796975089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
        b=U6eCM+yx20XFdqrWW7ATyxg4y+UA0bfnTNJ0yhlm13H1LdCRoutND7b6ljXwyDVXGo
         Iz69VPIw8I8MXkphmwfzgOQuVpo9DPOeY+PjTQ1LET143J7vTniG9lyNvSKyjQBDaYf/
         qlpTKe73pDpB0d3J9INgDjr3zZO73Y/O1/AR4MGrRSqM3tTKzvgqn7VFoNM55SacyCu9
         ci1Ni9fs8fKJ0CxNCKxM/JCMgGeUvHBYNQ2UDJRVi0vD2BRVTKeti0Vvd6EjMgvM+DVj
         MydLY1pjg4NoCFKEo7/3GGvFrWIMuLdLQLcGd+yimboHRGVH6RNfcPcQgwomkySToBtl
         pV/w==
X-Gm-Message-State: APuU4Z8mmYvt6cSUTO8NvzoUxsXMGsMMqomdheEj9fE3MzbLws/YjLtO
	7QJzdNul9FmlQ34jiGtr1uQhaISdD3iLQXCN7go5xTpxgt9hWFIFDn8lt8mT8pUuyOhGhH2F+p6
	ryKvPNUtvPWQlRBU00daDZM49KETAUxZQPAB77J5ycrIaUW2h5uc6WDImGC3aOc84MQ==
X-Gm-Gg: AZFdTZd7AnwAwQJVDw/5BHP9oAEDc3NdByuyePHCy0mmi+P+lPg4N6t3T9Xse+UBGQY
	M3Xik04IeVQ44ZxksUOkgVwYpNC6gE/h1riTZ95aZs44yJi6mwbmhcXLahf0dO3obgKDmyYtQeL
	1mtMqz0z8YGpJOH6Db/cCTEZGZtdSWJzoZ0jKw22tXHwKVbE1MX4OG/5tQvoexILmWeosfVa3Vy
	LaXsrbeHlBF5ARBZILLCK9M+J7hvAj1CUQt+r7VtLWSgp/lz5MOfvmOCr4WZOSZujohzB/7zpFj
	v6UlXdFqGJGdRagofd4UP96V4GAnFH/ZMnEUHF+WZmbnUR/EXIABdBNF3PkeLnCDkxMTP0pLaSg
	4X46qKzQozIPAV/8FLDiA/EZ4gMEg3uK/0IXrRtqRtJBM4GwNm70W3UmCXGtj+5dnlEJjdZCkuH
	ZHTcazksn/0w4Y
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr173070385a.38.1796370288765;
        Thu, 03 Dec 2026 23:44:48 -0800 (PST)
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr173068685a.38.1796370288338;
        Thu, 03 Dec 2026 23:44:48 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm149518755e9.2.2026.12.03.23.44.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:44:47 -0800 (PST)
Message-ID: <39aeddf4-53b5-4057-beec-11d3ef4b1d94@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:44:47 +0200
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
Subject: Re: [PATCH v4 06/14] media: qcom: camss: csid-gen3: Fix the RDI
 timestamp controls on Titan 690
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b126f71 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=bA9NzkR54MekYop0FngA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: STBkXxfDBRUgb6_mS9Ra_HIudub8pXg0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX8CVglfFGC+ZP
 NcnykgX56pmQqW8ZxxXBNNLIAdi/gh8fVQrB2s+4POisEkJqU8nTBjxJwPFGgR/WqkHgAeWn+WH
 1M4lt58bSBouh01AoYIfbX69GlVTSKXj6G2O9cjKaLXMCDXi41UvQn8l45dkOzKEQvpHRqKB91D
 Vek9HQbsft4Oq9nXEvclZ+70iURV6m93C/KH/NDW9mLi8FqSXXQEJ7M1/52hmBSxLPBHtMh9iq2
 H1H0h3tfh596C/hOMqjVWTJOj5tnEgnwl5ibFpT4mXxoGPx9ohQ3wu+qk9+8Qw0BMXBVxLILY3B
 vuIZgi0eF918w8uspbZ2CQ2aGhLYhjZKzwCiCldv6qUwJKEDICdbcxKdm4U1nBJsolTyO5kzJUP
 W+HP/80ohPGAV5hgomqkIOJRCWXNwWxxBHBteglLQi6EYl9TLucM5n6AvJ4ifMuteuCvU4KiJd8
 gyj9Ybxoj5X4xHWnbdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX/JScSRUPNhpl
 y2jF0mFsYdB/8QN7idgs9i23z9pCGDepTJmVRYZQ+mibCd4uKStevMrU+qhJDPqluAOs+l46vPq
 cgeud8Ewyfp51alJXSCa01KDpnSehFQ=
X-Proofpoint-GUID: STBkXxfDBRUgb6_mS9Ra_HIudub8pXg0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040030

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> The RDI timestamp enable and strobe select bits are programmed at fixed
> positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
> narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
> 8300 the current values therefore land on unrelated fields of RDI_CFG0
> and the timestamp latch is never armed.
> 
> Pick the register and the bit positions per SoC, and program them with a
> read-modify-write of their own rather than folding them into the
> RDI_CFG0 value, which is where they no longer necessarily belong.
> 
> No functional change on the SoCs that keep the controls in RDI_CFG0.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
>  1 file changed, 18 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> index 6a538d825f78be5cf64691c351149b0a8fa68c3d..5dce6f722d05817f43341d22560cbe32def08cf0 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> @@ -80,8 +80,6 @@
>  #define CSID_RDI_CFG0(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
>  					(0x300 + 0x100 * (rdi)) :\
>  					(0x500 + 0x100 * (rdi)))
> -#define		RDI_CFG0_TIMESTAMP_EN		BIT(6)
> -#define		RDI_CFG0_TIMESTAMP_STB_SEL	BIT(8)
>  #define		RDI_CFG0_DECODE_FORMAT		12
>  #define		RDI_CFG0_DT			16
>  #define		RDI_CFG0_VC			22
> @@ -103,6 +101,17 @@
>  #define		RDI_CFG1_PIX_STORE		BIT(10)
>  #define		RDI_CFG1_PACKING_FORMAT_MIPI	BIT(15)
>  
> +/*
> + * Titan 690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, with the
> + * strobe selecting which event latches TIMESTAMP_CURRx at bits [1:0] instead
> + * of [9:8].
> + */
> +#define CSID_RDI_TIMESTAMP_CFG(rdi)	(IS_CSID_690(csid) ?\
> +						CSID_RDI_CFG1(rdi) :\
> +						CSID_RDI_CFG0(rdi))
> +#define		RDI_CFG_TIMESTAMP_EN		(IS_CSID_690(csid) ? BIT(4) : BIT(6))
> +#define		RDI_CFG_TIMESTAMP_STB_SEL	(IS_CSID_690(csid) ? BIT(0) : BIT(8))
> +
>  #define CSID_RDI_IRQ_SUBSAMPLE_PATTERN(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
>  							(0x348 + 0x100 * (rdi)) :\
>  							(0x548 + 0x100 * (rdi)))
> @@ -188,10 +197,8 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
>  	 */
>  	u8 dt_id = port & 0x03;
>  
> -	val = RDI_CFG0_TIMESTAMP_EN;
> -	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
>  	/* note: for non-RDI path, this should be format->decode_format */
> -	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
> +	val = DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
>  	val |= vc << RDI_CFG0_VC;
>  	val |= format->data_type << RDI_CFG0_DT;
>  	val |= dt_id << RDI_CFG0_DT_ID;
> @@ -207,6 +214,12 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
>  
>  	writel(val, csid->base + CSID_RDI_CFG1(port));
>  
> +	/* Arm the SOF timestamp latch, whichever register holds its controls */
> +	val = readl(csid->base + CSID_RDI_TIMESTAMP_CFG(port));
> +	val |= RDI_CFG_TIMESTAMP_EN;
> +	val |= RDI_CFG_TIMESTAMP_STB_SEL;
> +	writel(val, csid->base + CSID_RDI_TIMESTAMP_CFG(port));
> +
>  	val = 0;
>  	writel(val, csid->base + CSID_RDI_IRQ_SUBSAMPLE_PERIOD(port));

Although i am not a fan of having all of those define wit is_lite IS_CSID etc. 
It makes code difficult to track. But that is my opinion.

That is not what this change introduces i am just noting. Appart from that:

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji



>  
> 

