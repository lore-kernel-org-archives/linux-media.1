Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630255;
	b=l7///ji2l0PlOTECxRPzM9ouIiA6z27h8WUv4StAodufyAVLRpyp5sWtFW+7Sfa5+2Zj
	 h30hI/UJKVhkvddoR0KjSrusHTA96oJsKQhQ8d9qBj2UqviZFT4mcJ7wFLc4m3usm7Fwc
	 C90CUo0DMsmwQR/0373AZVBhJiu34/W5tTlDoKuKxldNfRC2Jkpy+QzPncMWTbONighkv
	 7PGy6gkkVoFtbY6IAQz7o4di2EyYNKvMYRyeyVFpQ1GlKMU3y4yRMb6qD2rFwzQJQ+kC4
	 vcvt8wlaU8+Hm906ZYFag5ao+1i+VzDuCM208EKfFhwFmnmH0HweMDfbQmYrvADyeTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvFtigdKGsFa11GW6PpYEXesW+Vxx8K4e8wbqFUc7Zg=;
	b=Udv34UhZNmLu64++WjHefc2c4Sios8Yj5EqMFwx6Zbx6gNM+9W6XUChXUDq71pYU58ES
	 GH0GXrtnGuibQOQVLLg47it4n9+e1351ZYl878f7YfT1lBtxeLyp3gSVIHz2lKn8gAcFf
	 GBz9zFIVDi4yQYjaWbwjiYAYeGneduHSDIVYo5v/N89urYecsfC6zyo9W6/j52Mk7mmoO
	 AGYb9F/8C12WEZ++ZeN0MrSvctb/navkrIlTUgveVkXmBHU7NtiKf25A9FpIOJoETHR51
	 /UFbuI1b1XHnlpUcgbrpodJQdcATz6vH46c7UPwW5NsUxPSq160/cBuYO1IqCv02VvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQidTSgw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbO8OCBR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4211D606A324
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 07:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4211D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQidTSgw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbO8OCBR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76ju972321784
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 07:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AvFtigdKGsFa11GW6PpYEXesW+Vxx8K4e8wbqFUc7Zg=; b=FQidTSgwfVyVZpGY
	YrBNc6lMIL0+E5LzXZOqx3cFWlbycHrCTRys1dpOUrXXbRT4q6jHfIBV9afF+h0e
	kp/YKV/EhYqj29+77wArRzUcoxbv984B2c78oSFAZb6Hw16Ku8XUQnTCDIN55BUB
	pLHwIMpjKFDs5mknRRHewXPx1CB4EbbVh84lNf99Uuo6Eua/l7uRAiTjNhfFqfvC
	eL3B18M9AVcwN92eM+G1LxZvF4T/EO0SAuoLvk0Qw3JIAOiU6Nt5lo8aeUHBum4b
	mER2IDpgGefmPKKPT+PRSJNHWJvfkB2LCbIuPq71ystjbDm6vBvJsHJjwJ12Dd+S
	4r2WfA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6cer-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 07:57:33 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2665444a91.3
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 23:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630253; x=1797235053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvFtigdKGsFa11GW6PpYEXesW+Vxx8K4e8wbqFUc7Zg=;
        b=RbO8OCBR1gbWZYxvFm94RpQ3TrHeIturmisw/TCAsU9U0pppdvBEoA8RsFk8dme3L5
         osWqLZtP6UPMtfS/vCtoppv4ZBtcRW5/aOJkmh5AI+9CGxmOB9Zhp+uMgBApEEX94mnz
         DVlRaKJG0ct8nObB3ANuIip1lifqUu5wMwGiJKGTXxpGah+YQLHLM09+Iip7PKtzfs+e
         Is+jjHC0WgXfpvFthfiHf9QJK+yuOUmAFMBCfzq686Kv2MIGxOkkqAgXzluNKGwjsGeL
         SRc7nsEYbGwc6m//buiqnX9zrME6gOTdQszDMHRA4mLKNnSsPqeZrwPyk7h3+uY+GQaT
         xSow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630253; x=1797235053;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvFtigdKGsFa11GW6PpYEXesW+Vxx8K4e8wbqFUc7Zg=;
        b=Y22iTwaxhCEoRH6Y8H3nJ6tXEQaj4KKAnnNiJmcLoj15BiV3bt17vhTDIjy5xEyEWS
         9dKCFEHD+F/U49u0VC8ORE5mqh1zIZAy2WQhAdktmbzyWo89cKRYZ9w/dWi+SYPzFfjN
         C8e1FLBbTS5n/iB86ronzvWVuDq2VqShpIO1bhGrMUUjDC6omgVqb09RnxAcWc4M1+1t
         8jhO6NAMuy1nubm88HtXJLQMYSLDQa0lixn/j+PKyqHwS1lAHA+mvLDbZutycWu1YpJu
         fAx4KULy5HnYZLvPy3djyCU5y55mOtL01W3/3aDDoSMvFGPAOLMV/4BqdyYp55i6xF0P
         SLuw==
X-Gm-Message-State: AB4q+uGNEr8pEYQJOSQKS66fkjsej5fJ4xG2eVPZ0izSPcjuSvzN6KNu
	xp5qJLayjU6pxXn3aAE+y9Sl3agNj/ImJcEpIToqRGJ84NvbR4+hM8qJ1NQyXmGay+gIU2oMhqr
	Th4EEPcPq4PlOuo3HD03XePJ75D29UsSgyuzB+a93it2Ar/iqzd3fZCv/wdWSI4qxhA==
X-Gm-Gg: AZFdTZegeH0cvFRm69ncTbcAPguiG492rPjYQK2A7XKzz0S8TYBMCQYrckEfzHzByIX
	GAl70GE8kepCQH5xt3+OKuiTY7skGIL6yXNMCiQ8RFRG8n7h/kpAVinEXVDx3X8nPCnSDMqk5D0
	B4hPtUwArL2ACQfqn5qFdDhoAIcI3YX9EJgQ2JRMu8A3yfDvGxHJBNjgZ4OUzNYAJLMBd+CEh0H
	kfNKkN781gFKwocxcmGE9jczEDRAHZlaQDlUb8ysvk72ymudOgoGQsuRWKFRbyA2OULXUqMuM94
	Je6RvxjZNtTdV/9F39g0bwjVF6eLafXZm+twyTGsn7hxAM4CkNJkw67mvUiNiLyTRf6emQ4ED+d
	YOYqQNq0N8EfcYVu+ttvq2z5ejt5n86uUnP53JnL4SGluZ2i1azTL1nwNxIaxs0HwCydfWbyIwD
	MrrTw=
X-Received: by 2002:a17:90b:4b81:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b5e0537a4fmr9159676a91.3.1796630252485;
        Sun, 06 Dec 2026 23:57:32 -0800 (PST)
X-Received: by 2002:a17:90b:4b81:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b5e0537a4fmr9159667a91.3.1796630251983;
        Sun, 06 Dec 2026 23:57:31 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm20632698a91.14.2026.12.06.23.57.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:57:31 -0800 (PST)
Message-ID: <921a917f-e59f-4689-84c5-01e13965c07f@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:27:27 +0530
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
Subject: Re: [PATCH v2 08/13] media: iris: add VP8 decode support on Gen1
 firmware
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-8-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-8-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXxvpAbrYkeS4J
 14u3nG/Qpf8ibDqXgS9AMoRD0mAf2YphxSF9W03dfeIhhGolcIaHkd52001BlbaIpKRKwsnWvU3
 vjvNzaXJh5UUpD9meR9uyHq5fj9/TSM9s4n4obkaRUj92Rj0Jpepj2HP8eNdKjc9I5Lh3n5DWPq
 U8dfFTxLy+Mx/SVf4Lwy7aAjeSjFNj47Tyoxf0E2KVAnWrWHAi0cVuaeHg9xu8WY/ANXbN1rW1X
 MKW+RoKXmLKNMQExcYncVuR2X53+N5CjKL18REQAkqjLfz25QOdC26AOJUyt6AC8vvA5Q53PU92
 gpYpPGUV2RMqRqfDc4naeKjCVOQiRnOYU8cgtOxbHSjHoX+1ojB1pV64jKKqPrh5Zgtz6Vuk0UB
 /xV1IXyQuCMrH0kL9XiG+WPNRqi0MUcaUY45wRWgyo1AmaPn1mhobdz1wp76Bn8ODaCYKWcnAuU
 IkbmVehZIClhKauxPAg==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1666ed cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=EX1PVT3NHuVfgy2sjlYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX2xRylFpJLV6q
 uhmuS0DPKG+BOGf1zA2/0TuVrrqGiMMaS9kdCbVIH/btwrvD2CDZ4XHMuga8wwvMCFDDjwwA2i1
 OSDtsmVYbd9ZMVG4GYyR2PPLJ6f3zK8=
X-Proofpoint-ORIG-GUID: CdHAZrLYkkISzJ6NoDTN_geglV3yLpLr
X-Proofpoint-GUID: CdHAZrLYkkISzJ6NoDTN_geglV3yLpLr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The Gen1 firmware supports decoding VP8, but the iris driver never
> advertised or wired up the codec.
> 
> Add the VP8 HFI codec code, map V4L2_PIX_FMT_VP8 to it in the Gen1
> session open path, and compute the VP8 internal buffer sizes (bin,
> collocated motion vector, line and probability-table persist buffers,
> which reuse the shared VPX helpers). Advertise the codec through the
> Gen1 decode format list.
> 
> Register the VP8 profile menu control read-only and fill it in from the
> profile the firmware reports with the sequence change.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c      |  7 +++
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 ++++++-
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     |  3 +
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  6 ++
>  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 36 ++++++++++++
>  .../platform/qcom/iris/iris_platform_common.h      |  1 +
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 67 ++++++++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 +
>  8 files changed, 143 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index f1903e028ea8..dd1ecf1d90ca 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -29,6 +29,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
>  		return PROFILE_HEVC;
>  	case V4L2_CID_MPEG_VIDEO_VP9_PROFILE:
>  		return PROFILE_VP9;
> +	case V4L2_CID_MPEG_VIDEO_VP8_PROFILE:
> +		return PROFILE_VP8;
>  	case V4L2_CID_MPEG_VIDEO_H264_LEVEL:
>  		return LEVEL_H264;
>  	case V4L2_CID_MPEG_VIDEO_HEVC_LEVEL:
> @@ -180,6 +182,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
>  		return V4L2_CID_MPEG_VIDEO_HEVC_PROFILE;
>  	case PROFILE_VP9:
>  		return V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
> +	case PROFILE_VP8:
> +		return V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
>  	case LEVEL_H264:
>  		return V4L2_CID_MPEG_VIDEO_H264_LEVEL;
>  	case LEVEL_HEVC:
> @@ -582,6 +586,9 @@ int iris_set_profile(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_
>  	if (inst->codec == V4L2_PIX_FMT_H264) {
>  		hfi_id = inst->fw_caps[PROFILE_H264].hfi_id;
>  		hfi_value = inst->fw_caps[PROFILE_H264].value;
> +	} else if (inst->codec == V4L2_PIX_FMT_VP8) {
> +		hfi_id = inst->fw_caps[PROFILE_VP8].hfi_id;

iris_set_profile() is only used by Gen2 caps, and VP8 is Gen1 only, so
this branch is never used. Please drop it.

> +		hfi_value = inst->fw_caps[PROFILE_VP8].value;
>  	} else {
>  		hfi_id = inst->fw_caps[PROFILE_HEVC].hfi_id;
>  		hfi_value = inst->fw_caps[PROFILE_HEVC].value;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 4b38af68625e..178de720246b 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -30,6 +30,17 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
>  		.hfi_id = HFI_PROPERTY_PARAM_WORK_MODE,
>  		.set = iris_set_stage,
>  	},
> +	{
> +		.cap_id = PROFILE_VP8,
> +		.min = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
> +		.max = V4L2_MPEG_VIDEO_VP8_PROFILE_3,
> +		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_0) |
> +				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_1) |
> +				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_2) |
> +				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_3),
> +		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
> +		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
> +	},
>  };
>  
>  static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
> @@ -425,6 +436,13 @@ static const u32 iris_hfi_gen1_dec_fmts[] = {
>  	V4L2_PIX_FMT_H264,
>  	V4L2_PIX_FMT_HEVC,
>  	V4L2_PIX_FMT_VP9,
> +	V4L2_PIX_FMT_VP8,
> +};
> +
> +static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +	V4L2_PIX_FMT_VP9,
>  };
>  
>  const struct iris_firmware_data iris_hfi_gen1_data = {
> @@ -842,8 +860,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  	.inst_fw_caps_enc = inst_fw_cap_gen1_ar50lt_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen1_ar50lt_enc),
>  
> -	.dec_fmts = iris_hfi_gen1_dec_fmts,
> -	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
> +	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index ba0be31efa00..1f210a9a9a99 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> @@ -105,6 +105,9 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
>  	case V4L2_PIX_FMT_HEVC:
>  		codec = HFI_VIDEO_CODEC_HEVC;
>  		break;
> +	case V4L2_PIX_FMT_VP8:
> +		codec = HFI_VIDEO_CODEC_VP8;
> +		break;
>  	case V4L2_PIX_FMT_VP9:
>  		codec = HFI_VIDEO_CODEC_VP9;
>  		break;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> index 699f22cc7255..07d128fe96ee 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> @@ -14,6 +14,7 @@
>  #define HFI_SESSION_TYPE_DEC				2
>  
>  #define HFI_VIDEO_CODEC_H264				0x00000002
> +#define HFI_VIDEO_CODEC_VP8				0x00001000
>  #define HFI_VIDEO_CODEC_HEVC				0x00002000
>  #define HFI_VIDEO_CODEC_VP9				0x00004000
>  
> @@ -61,6 +62,11 @@
>  #define HFI_HEVC_LEVEL_61				0x00000800
>  #define HFI_HEVC_LEVEL_62				0x00001000
>  
> +#define HFI_VPX_LEVEL_VERSION_0				0x00000001
> +#define HFI_VPX_LEVEL_VERSION_1				0x00000002
> +#define HFI_VPX_LEVEL_VERSION_2				0x00000004
> +#define HFI_VPX_LEVEL_VERSION_3				0x00000008
> +
>  #define HFI_ERR_NONE					0x0
>  
>  #define HFI_CMD_SYS_INIT				0x10001
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index a1167ce524ff..88d625589eab 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -12,6 +12,41 @@
>  #include "iris_vdec.h"
>  #include "iris_vpu_buffer.h"
>  
> +static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
> +					       u32 hfi_profile, u32 hfi_level)
> +{
> +	struct v4l2_ctrl *ctrl;
> +	u32 profile_id = 0;
> +	int profile = -1;
> +
> +	switch (inst->codec) {
> +	case V4L2_PIX_FMT_VP8:
> +		/* the firmware reports the VP8 version as the level */

Here decoder reads VP8 version from level field, but in patch 13 encoder
sends it in the profile field (HFI_VPX_PROFILE_VERSION_x) with
level 0.
Which field does the firmware expect for the VP8 version? Do decode and
encode really use different fields, or should they be the same?

> +		profile_id = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
> +		switch (hfi_level) {
> +		case HFI_VPX_LEVEL_VERSION_0:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_0;
> +			break;
> +		case HFI_VPX_LEVEL_VERSION_1:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_1;
> +			break;
> +		case HFI_VPX_LEVEL_VERSION_2:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_2;
> +			break;
> +		case HFI_VPX_LEVEL_VERSION_3:
> +			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_3;
> +			break;
> +		}
> +		break;
> +	default:
> +		return;
> +	}
> +
> +	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, profile_id);
> +	if (ctrl && profile >= 0)
> +		v4l2_ctrl_s_ctrl(ctrl, profile);
> +}
> +
>  static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  					      struct hfi_msg_event_notify_pkt *pkt)
>  {
> @@ -161,6 +196,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> +	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
>  	if (event.bit_depth || !event.pic_struct) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 47bca539d50d..13f94af2a9d9 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -131,6 +131,7 @@ enum platform_inst_fw_cap_type {
>  	PROFILE_H264 = 1,
>  	PROFILE_HEVC,
>  	PROFILE_VP9,
> +	PROFILE_VP8,
>  	LEVEL_H264,
>  	LEVEL_HEVC,
>  	LEVEL_VP9,
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index a8170e5fa9e6..8d5692c82afb 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -293,6 +293,11 @@ static u32 hfi_buffer_persist_vp9d(void)
>  		HDR10_HIST_EXTRADATA_SIZE;
>  }
>  
> +static u32 hfi_buffer_persist_vp8d(void)
> +{
> +	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE, DMA_ALIGNMENT);
> +}
> +
>  static u32 hfi_buffer_persist_vp9d_ar50lt(void)
>  {
>  	return ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE, DMA_ALIGNMENT) +
> @@ -715,6 +720,60 @@ u32 hfi_buffer_line_vp9d(u32 frame_width, u32 frame_height, u32 _yuv_bufcount_mi
>  	return _lb_size + vpss_lb_size + 4096;
>  }
>  
> +static inline
> +u32 size_vp8d_lb_fe_top_data(u32 frame_width, u32 frame_height)
> +{
> +	return (ALIGN(frame_width, 16) + 8) * 10 * 2;
> +}
> +
> +static inline
> +u32 size_vp8d_lb_pe_top_data(u32 frame_width, u32 frame_height)
> +{
> +	return (ALIGN(frame_width, 16) >> 4) * 64;
> +}
> +
> +static inline
> +u32 size_vp8d_lb_vsp_top(u32 frame_width, u32 frame_height)
> +{
> +	return ((ALIGN(frame_width, 16) >> 4) * 64 / 2) + 256;
> +}
> +
> +static inline
> +u32 hfi_iris_vp8d_lb_size(u32 frame_width, u32 frame_height, u32 num_vpp_pipes)
> +{
> +	return ALIGN(size_vpxd_lb_fe_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
> +		num_vpp_pipes +
> +		ALIGN(size_vpxd_lb_se_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
> +		num_vpp_pipes +
> +		ALIGN(size_vp8d_lb_vsp_top(frame_width, frame_height), DMA_ALIGNMENT) +
> +		ALIGN(size_vpxd_lb_fe_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
> +		2 * ALIGN(size_vpxd_lb_recon_dma_metadata_wr(frame_width, frame_height),
> +			  DMA_ALIGNMENT) +
> +		ALIGN(size_vpxd_lb_se_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
> +		ALIGN(size_vp8d_lb_pe_top_data(frame_width, frame_height), DMA_ALIGNMENT) +
> +		ALIGN(size_vp8d_lb_fe_top_data(frame_width, frame_height), DMA_ALIGNMENT);
> +}
> +
> +static inline
> +u32 hfi_buffer_line_vp8d(u32 frame_width, u32 frame_height, bool is_opb, u32 num_vpp_pipes)
> +{
> +	u32 vpss_lb_size = 0;
> +	u32 _lb_size;
> +
> +	_lb_size = hfi_iris_vp8d_lb_size(frame_width, frame_height, num_vpp_pipes);
> +
> +	if (is_opb)
> +		vpss_lb_size = size_vpss_lb(frame_width, frame_height);
> +
> +	return _lb_size + vpss_lb_size;
> +}
> +
> +static inline
> +u32 hfi_iris_vp8d_comv_size(u32 frame_width, u32 frame_height)
> +{
> +	return DIV_ROUND_UP(frame_width, 16) * DIV_ROUND_UP(frame_height, 16) * 8 * 2;
> +}
> +
>  static u32 hfi_buffer_line_h264d(u32 frame_width, u32 frame_height,
>  				 bool is_opb, u32 num_vpp_pipes)
>  {
> @@ -943,6 +1002,8 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
>  		return hfi_buffer_bin_h265d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_VP9)
>  		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_AV1)
>  		return hfi_buffer_bin_av1d(width, height, num_vpp_pipes);
>  
> @@ -976,6 +1037,8 @@ static u32 iris_vpu_dec_comv_size(struct iris_inst *inst)
>  		return hfi_buffer_comv_h264d(width, height, num_comv);
>  	else if (inst->codec == V4L2_PIX_FMT_HEVC)
>  		return hfi_buffer_comv_h265d(width, height, num_comv);
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_iris_vp8d_comv_size(width, height);
>  
>  	return 0;
>  }
> @@ -1014,6 +1077,8 @@ static u32 iris_vpu_dec_persist_size(struct iris_inst *inst)
>  		return hfi_buffer_persist_h265d(0);
>  	else if (inst->codec == V4L2_PIX_FMT_VP9)
>  		return hfi_buffer_persist_vp9d();
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_buffer_persist_vp8d();
>  	else if (inst->codec == V4L2_PIX_FMT_AV1) {
>  		caps = inst->core->iris_platform_data->inst_caps;
>  		if (inst->fw_caps[DRAP].value)
> @@ -1094,6 +1159,8 @@ static u32 iris_vpu_dec_line_size(struct iris_inst *inst)
>  	else if (inst->codec == V4L2_PIX_FMT_VP9)
>  		return hfi_buffer_line_vp9d(width, height, out_min_count, is_opb,
>  			num_vpp_pipes);
> +	else if (inst->codec == V4L2_PIX_FMT_VP8)
> +		return hfi_buffer_line_vp8d(width, height, is_opb, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_AV1)
>  		return hfi_buffer_line_av1d(width, height, is_opb, num_vpp_pipes);
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> index 2085e316a6bd..684b459c0cad 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
> @@ -66,6 +66,9 @@ struct iris_inst;
>  #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE_AR50LT (32 / 8)
>  #define VP9_UDC_HEADER_BUF_SIZE	(3 * 128)
>  
> +#define VP8_NUM_PROBABILITY_TABLE_BUF (5 + 1)
> +#define VP8_PROB_TABLE_SIZE (3840)
> +
>  #define SIZE_SEI_USERDATA			4096
>  #define SIZE_DOLBY_RPU_METADATA (41 * 1024)
>  #define H264_CABAC_HDR_RATIO_HD_TOT	1
> 

