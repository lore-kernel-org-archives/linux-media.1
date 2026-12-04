Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395788;
	b=b5lnSrmSI0TVH3rD9P5PtL8J1AseJVA3mfwPUysWirTgheIR8SLmhPqYdFB6IghROHYh
	 Csjozuu84k5Vq8Qu5xuBdMzPemmMZoODcnIOfhyHWYRT7mWIC5f4Gh9iAyotSCUMvI9O7
	 dbKJuZeW7LsFMy4YPpxAJDp5U8PS5pi0CiQWkn041NKIBHMuXY5+mkHimBz1Qpjq4eR1e
	 x+i5OuNpZqV1tmIZa6keWDEIHCygHDkhWEPnODG04SF8sCkCfmj4/3iF2kP5Sslpu0Nn0
	 HEpg2nN3VWgkkpViUODCui6I6ubT1Vev8fGPDce1kMm4TVoRNRKSSi/k2FQuokDZ3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
	b=ylSwDGnOuX3fPcolMk1pFO6L52kchGraEz1etg743/WbjBo4VjrNscagUvK5+HoSJMLC
	 vDrcmWKU5U9qhsg3/jJkZu3LjrYFCUTNSEf4Tk6+2mDHLOvIyghPkkLcuVOKHHw0EULst
	 WeAm7RMrNbgeG3hrpcr6CqvGPL5kIznb1qrwUYuJDI3STZSCZ0Pd+ottKRDxVF2mTPZfo
	 auxNNThvjPtjmaG2hGbGO0+zPoLtT1ITYKz9RRMJlnioFI+pfpvLd1hS9yXlOvWNag9K6
	 +Hm0dw6a/O+a8AzF6Jnj1CxFm91NiwJnV3QiOdPgGuRFNZXmcwZdMeyYUkqikIntTpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dI2/HQ5s";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i6Va+USa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815E3606A33E
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 14:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815E3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dI2/HQ5s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i6Va+USa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQhZL2871440
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 14:49:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=; b=dI2/HQ5sYVS2lpm4
	ZdkQ7fTsI/GccH20M7nQF7xUDRkmA1VRBz1KZfMz1f9zNZa9aRewLG4MAG8qSTv7
	GNjNDsR+2Uy7V5fUkAOvptGTGBEukGOkvyuWPR3D74+R80jY9U/O7mQpQKWg3ng0
	nk1+Y58yMP5oUaKLjMcmG9P6FIkrmqchNdwOgZbpRppENUfkVtWwk4WdvC8DY5yW
	OhlpJUp8RU0LIbnBvm31ByO+Uw/7ZgzgCMiOVcBTGy8zUnJaCIS2TGVZ6JZa96Ea
	alQIb0c6zD0tffp+HuqwMMhEibxkgxQngn5hD+QYR9MrTs0d8xUAg3uNG8VubX0z
	M0vD8Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xsqtv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 14:49:45 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e171e35d7so55700241.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 06:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395784; x=1797000584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
        b=i6Va+USa9arlldZup8zgbIrvt+TA1UgtWOTgJWcBiSNF4S0Iyacn2PHz1YbfV50lul
         D1A5iGYuFuwBcX0fa2qjRcvu1GXgdkfT3TTPeTCbt4emksEt83A5oTvxr2KwsDPsm6vl
         RLtLKCsMY9V5Ywm5ZHtZdQz7HGEtgwUOaKoMXu6zBBaozspS7Jp2FmDNNJEs/os9lLPl
         UbRfvo1f/Da+zCjbyjw/TPdsYx4ryHDWGKF6W+9XrLZ+ZoW9Us3yJo5YjNKKDjHLoRhj
         tj6BsjZwOOd7tF90Vv0QMTJh5yp6VPwZkYbxx/W8bgz7HU/3pfKwZUs1jJuTeGZYkAH6
         RhDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395784; x=1797000584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1iUg7wHHc9B/HaE2k1wBapsSQW7GHCMb6nvDOHzHmQ=;
        b=WZuWBucc35FFi31IcLcyonzVTmj2IvbmXviXuF1EEirqK7sMVjAW2y6ZscPIp4Gcoa
         6lGkPhtheozO/gbNxFOO53C79fDN+Rd62mkmFOukGRzKsrmzEdhnGcU4NiPx4GzNjJja
         imnFOzfS2JM4gt/h2reCgtE64FnR250WnzIZkzfUbISqtrUEtM5CKGFb9K/tCephtBnz
         pKyyW0oSEsP/QjM/UDf2wqWPRAl+eGFwyVlBDwmn3aeKw549nR7fzddpZ23F5qKpPzAc
         9dwi0KkDgR84thwhNSqDv0mNslAkhqu6w5BLZYHMOSwFv+5oNd2VByppK/40ycQdWVgU
         /mJA==
X-Gm-Message-State: APuU4Z90D/y+SU9PZo8LbuPQ/BtbeXAdYQQKBxMkMGPZFnFoijqDoeJk
	4QnYKgEezmDxBhgdLiAc0xOJ5QoHrnMUMGhSTqWn6D7nUVHQuJaz7gDJJSqtrSirEhAVbezNL5T
	q+qpfzfUsmFIYpsLSAJu62MNzXwI2bdER3upU69OiUKyIlQ4x06oTx0wyuLetRhkE0Q==
X-Gm-Gg: AZFdTZeSQktFKh70hNRh2umudRowISnIcA4ae+tdxreQwt120MaW7xKypklnwjjBikp
	pLozhJFTwtUMj9o+V8VvxQC2svUqy3gZlZMSKy+LfkwaG9Sf1WDzlNT4lTk7GSuZMSCUl6bQtyJ
	zDAk1e5OxWsmxy64k3EVefUFKPDwMLRdrE6psEQuZbuecy9RXd/1TChYRC3pT6HcUScdsKkrkMy
	UcN0izQuxJUf7Psf5ZrKt0631dLnRTGNDXtH0tmsdLsi6HhTRwjrLHMk0sxdZ2O7RqWsfYOuJgQ
	lpTf6BdeZZXX2ZUhpKCNFuk3NZVY+EcNNObjClvwYv+7GiIUMlogkisZREeuHg+okIjbcPCf6ZH
	VGeTcbWUjOTaj2wA2RjYyjrvDM2K4uD7B6gP+pVy2AWrN0paowtoWDpDf7fDracXbP/GtJck/UH
	MXCGnsdRLz7PU=
X-Received: by 2002:a05:6102:6f05:b0:7cc:2152:4f72 with SMTP id ada2fe7eead31-7daec54eef8mr1449989137.1.1796395784100;
        Fri, 04 Dec 2026 06:49:44 -0800 (PST)
X-Received: by 2002:a05:6102:6f05:b0:7cc:2152:4f72 with SMTP id ada2fe7eead31-7daec54eef8mr1449975137.1.1796395783615;
        Fri, 04 Dec 2026 06:49:43 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm5269471f8f.14.2026.12.04.06.49.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:49:42 -0800 (PST)
Message-ID: <ad365131-0660-4c54-9523-482f314ee4f9@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 16:49:41 +0200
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
Subject: Re: [PATCH v4 13/14] media: qcom: camss: vfe-680: Report the address
 of the current frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12d309 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=jOkT29Pq_N8NIV_uLm0A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: io8kHR_owrFA2oaHVvTckUBUs2Sc8rUe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX+S4oVSzPxJA4
 QSzehyuzCTDIbSG9uNwSkLjOxqSSewf+wd+RJIC6LBrsyybGkOeoFqEu/Wev7J9KCo/xbMWCDKQ
 8y4EWokIaxiqewUupNoLxZUK6O7LDcARLK+CxCRgbXOLHAHLYijvItNe+nqOOXl1wDiulfnCipp
 pmE+7enOH3731vta26oHN9E4vxovEAyybcx1fOIH7lgXWHw2M9jK4PJeWFwffQpVuGHOD1gZ/6t
 U++47f+YxD6ooptD52C8+yYPuXtWmyY5mlUTyj8OrOmh/ycNY90aBPQ5NbHrHfNlJ9eA0Kw9Orm
 xDozkcKqdnIyrlMTdvyVz9TmY0oY4QyqyXpIjPfkocJcMJtZDinHfdVIP6+ZZ1TZsgg2rX3GZp3
 poww++YViS7UTlmkhlat0bnM3ggB1lYEtCk32rfMn1wzH1nKCYaIehXeHh+rhogHnGwfuFt4nOW
 13zmY0Ojjdr4dZwMJvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX5hryacaS9dOW
 cv5+tsS773ZVu8giuM4e7RuBSUbrFYP65sXO6S/tnfWGy2Uy5OlsIAA0cMhI/cuWt33b80A7sZC
 RXs4DNug7sXbZ7P6dRe2xqwoSh4bpxc=
X-Proofpoint-GUID: io8kHR_owrFA2oaHVvTckUBUs2Sc8rUe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058



On 12/3/2026 6:53 PM, Loic Poulain wrote:
> VFE680 write masters report the start address of the frame they are
> writing in their address status block. Implement the operation reading
> it.
> 
> The block was described as a single register, with the wrong offset for
> the lite variant, whose write client has one more register before it.
> Nothing used it, replace it with an indexed form.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-680.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
> index 99036e7c1e763a07c077e4ce024f3da2575a95e2..984621c1ac5e9083fc1a0581faafbd5772f5e5d0 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
> @@ -54,7 +54,10 @@
>  #define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
>  #define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
>  #define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
> -#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
> +/* The lite write client block has one more register before this one */
> +#define VFE_BUS_ADDR_STATUS(vfe, c, k)		((vfe_is_lite(vfe) ? 0x474 : 0xe70) + \
> +						 (k) * 4 + (c) * 0x100)
> +#define		ADDR_STATUS_CURR_FRAME	3
>  
>  /*
>   * TODO: differentiate the port id based on requested type of RDI, BHIST etc
> @@ -152,6 +155,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
>  	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
>  }
>  
> +/* The address the write master reports for the frame it is filling */
> +static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
> +{
> +	u8 wm = RDI_WM(rdi);
> +
> +	return readl_relaxed(vfe->base +
> +			     VFE_BUS_ADDR_STATUS(vfe, wm, ADDR_STATUS_CURR_FRAME));
> +}
> +
>  static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
>  {
>  	struct v4l2_pix_format_mplane *pix =
> @@ -238,6 +250,7 @@ const struct vfe_hw_ops vfe_ops_680 = {
>  	.vfe_wm_start = vfe_wm_start,
>  	.vfe_wm_stop = vfe_wm_stop,
>  	.vfe_buf_done = vfe_buf_done,
> +	.vfe_wm_curr_addr = vfe_wm_curr_addr,
>  	.vfe_wm_update = vfe_wm_update,
>  	.reg_update = vfe_reg_update,
>  	.reg_update_clear = vfe_reg_update_clear,


Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

