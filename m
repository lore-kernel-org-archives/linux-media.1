Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343414;
	b=P92IasXY+c/5C98O3jF/xB3ep1SOJGmAr+UiBUllc70qNDm795dTaHl8XzvtM2q92j5w
	 kLUr/vAlRtTaP5ckbp15ZiKD4hfmNTARfrzVjFWnADqEzr5M29gr4qEWS5xLFWShWQ2kl
	 iCIJTS0WrM/mTmbp1Bs3IrQlwuhO8IKmXeX6KUWlpt1NgpIBuO7KNewRMCyqO4O/DH0Rl
	 0gGD5GBmwVVtPPtVuaBkmJQclZQXytXYEcuzvXqbkxxDPH87bmpizXURqaejJEN54WpAN
	 DbvIy8zCH1gryXNP8pHv7NAi+qYbib4SgGmkH+8GaRrIK0Hvce6grjQDaZc7rrysNtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
	b=mtheInycG2xMUWbrrF5FU4MxViP9kUXeeNkMFxOOtFYgGHByh6+nCu2RdZ+5m3D7tDYl
	 lX96jhPr9nW92wzPMNu9Oj8iECFaa8oRs477sqGL8/QZFgYVEOfXentY/InBbgXTErUCF
	 QSbZUEQiWlQnJBHgW62kokiOKsGrAUoEigMkHnN6yoKdkhmpBnhr7TugCaxGSqIgHqOAQ
	 XnKOH1+D332vkmgoZVszmK+UDDl+4H0O/+WCrgNuqc66aesetIkaApE/h0oFgvb3h2955
	 VnvHO9nEgaGjx7tWv+vb2H3LhSSEv/lctdAVP/D3pg2R7+mrPhOrUtcHjBfJVJqq9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gyBrPL/i";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hj2OHlm9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A5A606A335
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 00:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gyBrPL/i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hj2OHlm9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6bFp2563893
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 00:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=; b=gyBrPL/iDEQjd4eG
	J8ywhP9pjLMlfXf2bwgbMMKgWx2gjGsxa54o7MC61wvOAiMji5h2clFOYacugtMj
	J12lzkZaRnLs04HYqQBDLoU679I9Val86RMIW3jJp54NMsrea/GguPDULeOjC5QL
	BeSoKFgWbeON93XtpZ1n3tRDQFmYLNs4fKUJMu+4UZUsW7YFMIAEun6HUcz7VV/a
	nlsyNoGsDXzEGfL2ZHKFo39TfbbyUPVyNQMPJxmmwmyK4LtXWhEh7BVR+ajRqjfi
	GeggkNoNR9GMbx1WgN8m0lleqNW6Xojc1Vtr09acHjtbtfWo4FPfMdo580SieTet
	b7KktQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg250r2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:16:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3847a8f4e77so71539eec.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796343412; x=1796948212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
        b=Hj2OHlm9lTEhKSbXX1Gg3PzYIryb4U6lbEE7ImYqBacDg8qHyI1uGuHFtFpJLj12BP
         bADr/U/IOrxz7mGj2wgMaNDc7B0RVac5BWsJblVMHtIegcU/Nl5yhGIs8/1hV8mLrf/1
         b+7HTD73mQ7QZYYEGrsGl7H8VaXKnEc2+y7YeokTOLZkbuA/mQZ/ja9URtOM7j9ZitOU
         dymv3oM+cMAGckU8n4I6RwXOg31pA/VUOB1F3nsD58KMe4nci9SNkgQNkcwbkRdkYXHH
         Fy0s0nP8J8oI6WOazGRRLKruKtiU64S+w+5RbXMgtydanwuseKpQb3mKeQzjZhsHrUdu
         w1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343412; x=1796948212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
        b=KLYEd3b8shz69/0ZoGwH8FG/SXWZLqMj0RJX0adfAewd+itQ+s4g8yvMy2hZ2FMyPk
         uYysCzCErEP9zhJrmIkyTqPoA8Myf1g/gtA774ups8/U8LPUdQsBPBjw4sh6XWZKmWqz
         YCKygmueG2scVTasOn+nsNCzLTiGS6nEJiCKFRewqmmaaceOLCfJMN98mmBNOq++ZfdE
         TtYFzODCT7/gbySY/mjqThdyX31IdLssEW90Y1ASXXwzNpkuOTSmM/T/LtWLtkai6uK/
         y6+GZgy0Jm3vIYfc0tUNoEjDeHfkqq1tmolSPNMIAHnHahZHKI8IP3Ip9YuBo3o9Tw9J
         m/+g==
X-Gm-Message-State: APuU4Z8k8ns6fu9TZiaRNvICpgIgGjDLmfnqZcK6Kmb7gWEcG/P+Qgnp
	AaIfA4HwLibcS0ADKTH1r20Qc+G9nHCto0cAH5mQYpanYge4Whw2IDfrbiVUNrdWc7WVJh0drmT
	rnwrDkxorVpabC3c09dvi6tV0PIKthxrJIpfrPhAbTaG+3tSDiIaPFKVOkIg3C1tOFsYM9FITJg
	==
X-Gm-Gg: AZFdTZeDn5VJX9HkDQ3HGg6mIgeK6U2pzJcEKcyWPG3SW3o7ydFqSCl2qMcxlV7yMwl
	BJ7N1ZMOVkKYP3hrsobMHWoljGFN7silwSJ7OVAcMdcxObSRfVhXgPUTzheyEfEWEM1iJ+7NzaN
	BHrHV1H8zGfbB0PBs5+El0+x8akakhbVMog7Tyvb+i6LoFTU26wv3eb9nuWnl7RWBFu0pGZ+4lz
	Jnpi3iIpBB507CeobDfM+gayZ4YFOoxaFmyhiR14UBYV7VtOMwBqWNUVrUlQL/8UoHWZUwYVWBo
	7ZG4ZcuGkHpGO989PfSbLDMRRrJAuaRBs7qwgTGfAaxAukVPgxAdcHT51lz0A1haJd7PJDNu6za
	xR0eOgIhw84gWwjIYJLLF5HLjQSeLGzK0rK8vfQ1kDPC/BjVB/wNpciUvZXrmix1YQ3N3Wn4Yvr
	N2UtBrlCI9x8EZL7BAwUzX8cFJbbySoD3DSw==
X-Received: by 2002:a05:7022:b19c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b5d70b8b70mr679342c88.2.1796343411704;
        Thu, 03 Dec 2026 16:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b19c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b5d70b8b70mr679302c88.2.1796343410817;
        Thu, 03 Dec 2026 16:16:50 -0800 (PST)
Received: from [10.110.118.8] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm1818487c88.6.2026.12.03.16.16.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:16:50 -0800 (PST)
Message-ID: <96b13037-296c-4408-a6ab-4070c51351ea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:16:48 -0800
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
Subject: Re: [PATCH v3 2/3] media: iris: Skip redundant HFI_PROP_TIER updates
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-2-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-2-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX+oE/r/UAsCRN
 rrUW7H8n6kYuhoDx1yw1DXCmVdyjthkUaFlpFPpEEyDcyRXZR6qsNQShjGp68tt/19fIX5kZOIO
 76rLZjCJNmYbKG6wYL6eK+CcQvC6pW8=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b120674 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TdMb-4CGHAFORaJU8_IA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: pGx2nB3WPuEKazzw4P4JCnDsNNfZumVk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfXwafV68ctK0zM
 MuOw/5NlcxN5ZM+lAgX1IY15yEgVQda3amNW3K/5NozBoUE4E48wux23N3bEND/NWKCPeyb1e80
 7hhjsK/fEFypm6yxjbHXwC49qB2P79VjqlrlqfUyGr76zKuAQDO5ZZs7iwAbj4X8joqJX+O2pwY
 EqRpJRlEJN8dsrLny4lnD+j3ZeE4J8cdoP4oDfZRW7XN8EtF+3Kt499g7TVhTNmsD1hMBDhNv+5
 KR7T1rChg94sz0uEXDOn8+Fp0fsaREpOL47f9dZYFUI85vkg4Uo956hmy9AU2Zfgyh18Lwb9KZS
 BpBMhvpJ/+/kWESsYPnblSYHGD1IEFYG+tzi0Q/tD1LsbhzmFTOclM/eTy9Ll8IlHgr2dHpW4eE
 cA0XzEXfie/IsXIDzV0j23nhW5r66g5VzoPC8fRmGz/HSWif7SIjT6fmIIYHPZqgWDUi/BF3Awp
 FFqkljtUKamuIGfa1yw==
X-Proofpoint-GUID: pGx2nB3WPuEKazzw4P4JCnDsNNfZumVk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040000


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> HFI_PROP_TIER is applicable only to HEVC decoding. For HEVC, the driver
> programs it more than once while setting up the session, and the value
> that ends up in the firmware is wrong.
>
> First, iris_hfi_gen2_set_tier(), called from session_set_config_params(),
> sends the tier selected through V4L2_CID_MPEG_VIDEO_HEVC_TIER on
> HFI_PORT_BITSTREAM. After that, iris_set_properties() walks fw_caps[] in
> cap id order. TIER_AV1 comes before TIER there, and both caps map to
> HFI_PROP_TIER and define a .set callback. TIER_AV1.set sends its default
> value of 0 on HFI_PORT_BITSTREAM and overwrites the tier sent earlier.
> TIER.set then sends the tier on HFI_PORT_RAW, which does not restore the
> value on HFI_PORT_BITSTREAM. The firmware is left with tier 0 on the
> bitstream port instead of the selected tier.
>
> AV1 does not use the tier property. Drop the TIER_AV1 cap and its enum,
> and make iris_hfi_gen2_set_tier() read the value from the TIER cap. Also
> drop HFI_PROP_TIER from the AV1 input config params.
>
> Fixes: 2af481a459a4 ("media: iris: Define AV1-specific platform capabilities and properties")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  3 +--
>   drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
>   3 files changed, 1 insertion(+), 14 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79bbd06ef8d2..3990e6562617 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -999,16 +999,6 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
>   		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>   		.set = iris_set_u32_enum,
>   	},
> -	{
> -		.cap_id = TIER_AV1,
> -		.min = 0,
> -		.max = 1,
> -		.step_or_mask = 1,
> -		.value = 0,
> -		.hfi_id = HFI_PROP_TIER,
> -		.flags = CAP_FLAG_INPUT_PORT,
> -		.set = iris_set_u32,
> -	},
>   	{
>   		.cap_id = DRAP,
>   		.min = 0,
> @@ -1856,7 +1846,6 @@ static const u32 sm8550_vdec_input_config_param_av1[] = {
>   	HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT,
>   	HFI_PROP_PROFILE,
>   	HFI_PROP_LEVEL,
> -	HFI_PROP_TIER,
>   	HFI_PROP_AV1_FILM_GRAIN_PRESENT,
>   	HFI_PROP_AV1_SUPER_BLOCK_ENABLED,
>   	HFI_PROP_SIGNAL_COLOR_INFO,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index fac61ece177e..9464543836c0 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -603,8 +603,7 @@ static int iris_hfi_gen2_set_tier(struct iris_inst *inst, u32 plane)
>   {
>   	u32 port = iris_hfi_gen2_get_port(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
>   	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
> -	u32 tier_cap = (inst->codec == V4L2_PIX_FMT_AV1) ? TIER_AV1 : TIER;
> -	u32 tier = inst->fw_caps[tier_cap].value;
> +	u32 tier = inst->fw_caps[TIER].value;
>   
>   	inst_hfi_gen2->src_subcr_params.tier = tier;
>   
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..973a6f91a49b 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -135,7 +135,6 @@ enum platform_inst_fw_cap_type {
>   	LEVEL_VP9,
>   	PROFILE_AV1,
>   	LEVEL_AV1,
> -	TIER_AV1,
>   	DRAP,
>   	FILM_GRAIN,
>   	SUPER_BLOCK,

Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>

