Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860730;
	b=jLiXxw3MaMRuPbkunDH3/+qaXiEeeUHMuiVQHRlw0e9mRnFHzwucLOmmH07UB8OKKHhV
	 aGnmv0yo1/HnvmusPIe0yPPLXwn4v8+AmQ+jAMc1z3iFS7OX4U6VhvhW2YjR6rBK5mZD7
	 glAz6Y9PcXwjHGo5HxhVU09y1qpYG141qMIa2W3hWjSbfIMNfM2ihDGGoQ7VXsFgA3SbO
	 H/PReHajVvVR5AyxzcN5KqO8vVWHPITAaMXffwqXHeMpZwf0zgamKNBupNk5DnGB1FLTW
	 Y8XJebx5yHV/BMi5DfG8oJ9YhsdEP+0U/j6cdeHd3UzXW8zH55TnWUIsjqZ/pGWW+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BdcA6wyYMNBGobHI7Lf2Pk5/Qtd2UHzD77850+AAQVs=;
	b=1pYaGRIEl+ghVMpdccau887aL1n0ydHOZhfv8w1qpT90kM2pjZ68RuIF2prX29wgRZBn
	 ytBDTCwJ5vmDBa415jw6yRbRMSvL/e1WEBdqs7GXQFJfcTo1Ga8TsaQ4CIC2hnrW11V8g
	 Rf01SaXHhgsrj1BihleR9G3iHfhvNKgK1v7xL5vb0YA1BzGECSAG66n3MNOwV/sNF4dpE
	 Yg6ydpvjLHMcU9TMUj8Ds34x6Gbl/rbjjT5N4mkSdlwubrSVjeJ6bTYAssuDj9V5FCKDO
	 ZXF0H3asFmHHlgSqkJmWDMWoCa5VGZBcK87d68CmHJmlTtIqnbOBaMnHwn36QMSa9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFfGF7AQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kFofhKyh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F48C606A683
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 13:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F48C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFfGF7AQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kFofhKyh
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVDYr2349959
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 13:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdcA6wyYMNBGobHI7Lf2Pk5/Qtd2UHzD77850+AAQVs=; b=KFfGF7AQX1Utx3TA
	Gz5sBY2tngeY9Tu9gYkdAx9C05Ntb2MFOmnwkCSGOreqgRkDYBR06dgWfGxxw01q
	0bvlOXGtfGh+ilOtn12SmXUXciqdvzFr7/KZaCg4yIszyrTvKochQT++yzlmFLcC
	RrURD6feF2RQaZThX2TdITASYnHkdaBtAPM/CVbdod+WSW5ru3QeMb2BwQ58dCZ5
	0kD6tQ2BWxJmf7XRV0gNJFrlbH9o8AcqAFrsjMNyuRZY7yBDiytWUnTAT/1CdT2c
	10mHngquc4ZbgHPfwRgGhKVLqrwv8uCff/yZBltreWVvlPqqY7mqk6X6mTxkykH7
	9vUWzw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9d1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 13:45:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f229e13935so2947678b3a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 05:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860729; x=1798465529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdcA6wyYMNBGobHI7Lf2Pk5/Qtd2UHzD77850+AAQVs=;
        b=kFofhKyhd/tMxYahPbtomOHEYg9vlND8j68gmt0OYIrIjfVoMF7/wYEKa9lyPY/HnU
         caHp5wJPbXOQtGKWX4cqam5hLAmvVdK9XDNbRB67hW4wGVcxbf3KhRk0WOkn+i1s0frE
         g8Q5ptdimayBmYZh76ZFN7Ld03MUfiSRt0JZ3EB9E8FRr68jH7owJbpUopivZPjPak8X
         6+yMp8dH9jQ8JR0fMEmlrzJ4qlZHBAb+KDfFpi/yNRP7puwy0f7Q8NMFdcW0EQoFDcqT
         oYevkmFcFYPz44VIF+GP43rlQLChXDtiCnoVnSl0fqdSr3F/gwMFM5bzVar8bSWWEc+9
         zpQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860729; x=1798465529;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdcA6wyYMNBGobHI7Lf2Pk5/Qtd2UHzD77850+AAQVs=;
        b=1WcHh/3AINmAJ+sNNnsCj8v1sefVjQgN5luF+mawg2jyl2EO861khDN+KuEqx+UMUA
         MQQYrpkAL4upvLXuzXaCDtRFtgEUGbQ3nkOa2I+DNaQfBw0JtvsouAUFHTNv7ZUdpt40
         2Q5q2/nNM8VJlYjCj5EzNl9gXGOgaLptYSzzEjD4YebQM9MnWQDrqyFHyr6u+voubvuq
         WW0R5Niwk9l1x7sy2gNjraNUs1wvdEkCgQc9CYSP/t8+nWs3oOANSTe3srFOvE8uDpNO
         UEDBk4L0q283oFcjRcuh4fyU5BexmgC/KZQAo1aVzET8+T4K7PEKZmr0UOOkwBNm8fsV
         qdpw==
X-Gm-Message-State: AB4q+uGIFU8dZfpMg+oPEUQzF6BqjXW1k+hYyyUxFtdTjv+fCM7ClOiA
	Xsf0+AxwffgBaR/bvjfnFZZnDx/RrIpGNIlz0egGc6ung3GSRY0EqCFP+R1Pw9/FVPIHTfnxD6d
	0/ky91n+IFRMiUa99yCNscm3ayzWtziC2JY6bd9XTuOu68AobQ0/JIbHXWqnLj2WOsQ==
X-Gm-Gg: AZFdTZdMuDtrq7J5LW4Ss2SOXCXSd0hijQwshEFlWe8YLKfxRseFRrhAUztp360Bb86
	Z+uvi52OemB+asbMU5H5feplnvxFCfm643Qkc4lzVbqPO3y2zIwVh6hs2381SdYp25P5zWpEyi1
	7/QG6+zfrRk43n3sK3zX0eEfcp0PTm15hNPoVDFMByQIo10/sojmJ5qCDh2m3bRQU6kw0RSIBFq
	NsHyQwNOOR7cPwGI0WpMtJUPH3y5Qy9dEPw0mTL5GC+TtiO8dUEVA5egH0+01PxSw6/IOQ7Ktnx
	WeWdJ1CTuL45es7kxy9PDgMqm/wZejEy6JAZYKwW4dbCQbQaXgB+4llnxuGzpEkkWxrYV4+YGZ8
	dlmNGXrpuKhsOmckJpzBaJy8D7zRdECbINeFZloFc4cpNUtn8JbbnSrJxT6jF1Zvloc/kqyiQKu
	TR0M2lkCKcPiZXRg==
X-Received: by 2002:a05:6a00:138b:b0:8f2:3b60:ff6b with SMTP id d2e1a72fcca58-8f2460f9900mr5228620b3a.23.1797860728745;
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
X-Received: by 2002:a05:6a00:138b:b0:8f2:3b60:ff6b with SMTP id d2e1a72fcca58-8f2460f9900mr5228602b3a.23.1797860728174;
        Mon, 21 Dec 2026 05:45:28 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b0e0sm5591814b3a.17.2026.12.21.05.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:45:27 -0800 (PST)
Message-ID: <2906ed85-d493-4c70-8fac-a537d9eaf774@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:15:22 +0530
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
Subject: Re: [PATCH v3 14/15] media: iris: report H.264, HEVC and VP9 decoder
 profiles and levels on Gen1
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
 <20261213-iris-vp8-v3-14-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-14-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX5i4zhh9tq8Vt
 bhZdIkLI9RWDPxbkmd3BBEl0v2/xo57agj6AveiCgh9NlaaWry6DSNKfsOIkDM51ve5f8TNj1qI
 sO7zwv52UruISnXisDZ0mUp+MYnWX3A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX8DRDgDymVBK5
 IIu+TE96CILgy1qBj59gZNRCqY/Ny3gRN9YJ/lFotPzGRmS723QiPTiPEw1OU6tPiaCovv5O0EH
 berU7ue25Ms1vBblnJ+blauKqet4eI38IB1GUNdtXsHnnRfX73AckQY5C29Tnq3679mvMJAQ5l8
 gQ9Hf5lly/Lletc4W/3ERjPmi5AIUmioIiecXD9T+QgzwL6FuSMcKghSRcCTqrMvw8hjZ8T5z8B
 dMMtbgHxeQO2WJKcvQQ9xepv1YMrmT3ylaxU5QWMgOBcgKR1IMb2AF2YOhc3Hugtnei50ato2F/
 IIH/cgpIy80Ruu+u77L9bXDBMjD+SQvrURAh4iWUlt54cl0wxR9+eHlelyCZOuJvZSh/Nzr4tOJ
 cYxrBxRJhuy1EtJPj5tME0/BmEPd4g0LxAs24g4F7AvYEDujMWBmdZB/uDMnatl6KnJR9pMeotZ
 VqZ7LY9hC5sqEPfeOqQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b292d79 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Vyty6QMOYP_VIOUvvZ8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: RdYIE9CUia59J49ia4Z7vzTvhPap1B87
X-Proofpoint-GUID: RdYIE9CUia59J49ia4Z7vzTvhPap1B87
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> On Gen1 firmware the decoder has no profile or level controls for
> H.264, HEVC and VP9, the same hardware running Gen2 firmware has them.
> Clients that pick a decoder by the profiles it lists have nothing to go
> by: GStreamer builds the v4l2h265dec caps from the profile menu, without
> it a 4:4:4 or 12-bit HEVC stream negotiates and goes to the firmware,
> which can't decode it, instead of to a software decoder.
> 
> Add read-only profile and level menus to the Gen1 decoder with the
> values the Gen2 firmware tables use for the same hardware, and fill
> them from the profile and level the firmware reports at the sequence
> change, as is done for VP8 and MPEG-2. HEVC Main 10 and VP9 profile 2
> are left out until the Gen1 decoder handles 10-bit streams.
> 
> GStreamer then also refuses streams that the hardware decodes but whose
> profile isn't listed: 4:2:0 8-bit HEVC labelled with the Main Intra RExt
> profile, which has no V4L2 value, and H.264 labelled Extended, which
> can't be listed because the hardware doesn't decode SP slices. On AR50LT
> it also refuses streams that signal a level above the one listed, even
> when their size is well within it: 14 of the 147 JCT-VC-HEVC_V1 vectors,
> Main profile streams of up to 1920x1088 labelled with levels 5 to 6.2.
> Those vectors now fail at negotiation instead of being decoded.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 174 +++++++++++++++++++++
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |   6 +
>  .../platform/qcom/iris/iris_hfi_gen1_response.c    |  59 +++++++
>  3 files changed, 239 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 5e38f13e72a8..8073e98e2a8d 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -61,6 +61,101 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
>  		.value = V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN,
>  		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
>  	},
> +	{
> +		.cap_id = PROFILE_H264,
> +		.min = V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE,
> +		.max = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_MAIN) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_HIGH) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH),
> +		.value = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = PROFILE_HEVC,
> +		.min = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
> +		.max = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE),
> +		.value = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = PROFILE_VP9,
> +		.min = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
> +		.max = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_PROFILE_0),
> +		.value = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = LEVEL_H264,
> +		.min = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
> +		.max = V4L2_MPEG_VIDEO_H264_LEVEL_6_2,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1B) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_3) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_6_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_6_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_6_2),
> +		.value = V4L2_MPEG_VIDEO_H264_LEVEL_6_1,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = LEVEL_HEVC,
> +		.min = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
> +		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_5_2) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2),
> +		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = LEVEL_VP9,
> +		.min = V4L2_MPEG_VIDEO_VP9_LEVEL_1_0,
> +		.max = V4L2_MPEG_VIDEO_VP9_LEVEL_6_0,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_5_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_5_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_5_2) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_6_0),
> +		.value = V4L2_MPEG_VIDEO_VP9_LEVEL_6_0,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
>  };
>  
>  static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
> @@ -531,6 +626,85 @@ static const struct platform_inst_fw_cap iris_inst_fw_cap_gen1_ar50lt_dec[] = {
>  		.hfi_id = HFI_PROPERTY_PARAM_WORK_MODE,
>  		.set = iris_set_stage,
>  	},
> +	{
> +		.cap_id = PROFILE_H264,
> +		.min = V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE,
> +		.max = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_MAIN) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_HIGH) |
> +				BIT(V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH),
> +		.value = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = PROFILE_HEVC,
> +		.min = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
> +		.max = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE),
> +		.value = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = PROFILE_VP9,
> +		.min = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
> +		.max = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_PROFILE_0),
> +		.value = V4L2_MPEG_VIDEO_VP9_PROFILE_0,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = LEVEL_H264,
> +		.min = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
> +		.max = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1B) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_1_3) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_2_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_3_2) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
> +				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
> +		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = LEVEL_HEVC,
> +		.min = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
> +		.max = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
> +				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
> +		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
> +	{
> +		.cap_id = LEVEL_VP9,
> +		.min = V4L2_MPEG_VIDEO_VP9_LEVEL_1_0,
> +		.max = V4L2_MPEG_VIDEO_VP9_LEVEL_4_1,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_1_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_2_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_3_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP9_LEVEL_4_1),
> +		.value = V4L2_MPEG_VIDEO_VP9_LEVEL_4_1,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
>  };
>  
>  static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> index d7cdebcebef7..7626492a80b6 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> @@ -63,6 +63,12 @@
>  #define HFI_HEVC_LEVEL_61				0x00000800
>  #define HFI_HEVC_LEVEL_62				0x00001000
>  
> +#define HFI_VP9_PROFILE_P0				0x00000001
> +#define HFI_VP9_PROFILE_P2_10B				0x00000004
> +
> +#define HFI_VP9_LEVEL_6					0x00000400
> +#define HFI_VP9_LEVEL_61				0x00000800
> +
>  #define HFI_VPX_LEVEL_VERSION_0				0x00000001
>  #define HFI_VPX_LEVEL_VERSION_1				0x00000002
>  #define HFI_VPX_LEVEL_VERSION_2				0x00000004
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 4d4bd5fa92d0..f7b49f22ded1 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include <linux/bitfield.h>
> +#include <linux/log2.h>
>  #include <media/v4l2-mem2mem.h>
>  
>  #include "iris_hfi_gen1.h"
> @@ -20,6 +21,64 @@ static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
>  	struct v4l2_ctrl *ctrl;
>  
>  	switch (inst->codec) {
> +	case V4L2_PIX_FMT_H264:
> +		profile_id = V4L2_CID_MPEG_VIDEO_H264_PROFILE;
> +		switch (hfi_profile) {
> +		case HFI_H264_PROFILE_BASELINE:
> +			profile = V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE;
> +			break;
> +		case HFI_H264_PROFILE_CONSTRAINED_BASE:
> +			profile = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE;
> +			break;
> +		case HFI_H264_PROFILE_MAIN:
> +			profile = V4L2_MPEG_VIDEO_H264_PROFILE_MAIN;
> +			break;
> +		case HFI_H264_PROFILE_HIGH:
> +			profile = V4L2_MPEG_VIDEO_H264_PROFILE_HIGH;
> +			break;
> +		case HFI_H264_PROFILE_CONSTRAINED_HIGH:
> +			profile = V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH;
> +			break;
> +		}
> +		level_id = V4L2_CID_MPEG_VIDEO_H264_LEVEL;
> +		if (is_power_of_2(hfi_level) && hfi_level <= HFI_H264_LEVEL_52)
> +			level = __ffs(hfi_level);
> +		break;
> +	case V4L2_PIX_FMT_HEVC:
> +		profile_id = V4L2_CID_MPEG_VIDEO_HEVC_PROFILE;
> +		switch (hfi_profile) {
> +		case HFI_HEVC_PROFILE_MAIN:
> +			profile = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN;
> +			break;
> +		case HFI_HEVC_PROFILE_MAIN10:
> +			profile = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_10;
> +			break;
> +		case HFI_HEVC_PROFILE_MAIN_STILL_PIC:
> +			profile = V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE;
> +			break;
> +		}
> +		level_id = V4L2_CID_MPEG_VIDEO_HEVC_LEVEL;
> +		if (is_power_of_2(hfi_level) && hfi_level <= HFI_HEVC_LEVEL_62)
> +			level = __ffs(hfi_level);

AR50 supports levels only up to 4.1, so menu stops there. A stream with
a higher level (HEVC up to 6.2) leaves the control at the previous
stream's level. Could it show highest supported level instead?

> +		break;
> +	case V4L2_PIX_FMT_VP9:
> +		profile_id = V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
> +		switch (hfi_profile) {
> +		case HFI_VP9_PROFILE_P0:
> +			profile = V4L2_MPEG_VIDEO_VP9_PROFILE_0;
> +			break;
> +		case HFI_VP9_PROFILE_P2_10B:
> +			profile = V4L2_MPEG_VIDEO_VP9_PROFILE_2;
> +			break;
> +		}
> +		level_id = V4L2_CID_MPEG_VIDEO_VP9_LEVEL;
> +		if (is_power_of_2(hfi_level) && hfi_level <= HFI_VP9_LEVEL_61) {
> +			level = __ffs(hfi_level);
> +			/* HFI has no level 5.2 */
> +			if (hfi_level >= HFI_VP9_LEVEL_6)
> +				level++;
> +		}
> +		break;
>  	case V4L2_PIX_FMT_VP8:
>  		/* the firmware reports the VP8 version as the level */
>  		profile_id = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
> 

