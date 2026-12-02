Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210996;
	b=uL+ZS+d8AbotrS5/+0eU3GmA8ygSTO9nUwsygfFEQ32sf8mG0FQLNBz9PrMmadyqhDju
	 tynhYzt10yZz5gq2msrmehQE5oxLFQV00q8myhDl+C+7szMRbuLXOdNAh5BNMd+ZDSBfB
	 q0xQc4/6er+a+wEBix79pL//sOfXBPYyo4Xs6tDssYmRP3/ynEOJkZhkco0cziHU7kRld
	 BVQ9foby/eVwIAcWgx0X/bsSzk6h9jNHwUs1Jjcp78bDvR8yKiw5gjvOmEy066JXh6oze
	 1cgXM2k6U1vMl9mHOuH0PM1cAE79W4ldtahShxZQ8XsH3oN5Eoja/HwJPIH39R3V89w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cA+AXHPlzrlPFiLh4YMdzB0JNhDptFvGmVgTu9Ygmmg=;
	b=fP0Ym6b7EPid8FfY8zxFW1wEQFTEWWpInasXb6PdunnLDi/3CuYarbOC2/MzeiLxTigx
	 oCJX5DE5O61+Prhed81sTpWU3CCEiGBzF494DPrl70I2YGbO7YXDCURlA9B7ImfxTBXf8
	 cr4jtqBovlvL8mGnNeeIjZhFiRo9a4vqe5OcSQsaFXqrup0jbP8mwrVmiYFhDnNrzOu/W
	 0RhIn/1Th6Z2+hZoqdHfw5FDixDBJkPDWJTvghqrDA6MxjEvLuyS2cbcydkYqXblp8HH9
	 kxOj8MdApNWFz54RtCd6r4gLUSOR35Z1rkx6jTung3UHhq9A9H38WMzay/AvTbh0wSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fVe8I8X/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bctmOHxE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1B6606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fVe8I8X/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bctmOHxE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BPJKB018913
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 11:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cA+AXHPlzrlPFiLh4YMdzB0JNhDptFvGmVgTu9Ygmmg=; b=fVe8I8X/mcpkT4N8
	ovMzXE4K8wIiM2rPGwJy1FT+PInSLIGd6x9LpNZS469tHGWlMr2EGA0H4ahkB02R
	3yBHb8zUzREwzl4D9VPUKz9zwwwqkjsfA+e/ElMEGe/PTu+R1K8FhSqexyVCU/QH
	eA43mVTfF9w2V2yI3RQ37MrQ46p0HRgRPPuQFPXV5wEH0wn4SKrmG8pR+g2v6PLr
	5KcDSRxW4qbmsW8oTpzi5mdTUkKs22lmXMKigtM2FT7k1uuLql2HKqfZrD/KAe4D
	ApFINy5Fe0Qq8nXufpLe3msMv7tEGYpqu4f2fC8ng+CjErep5jz7sanQU4d/29Lx
	72OkAA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b9yh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 11:29:55 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so7667972a12.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210994; x=1796815794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA+AXHPlzrlPFiLh4YMdzB0JNhDptFvGmVgTu9Ygmmg=;
        b=bctmOHxEZLa9ZcJtg+i7mxKsDxdtW6gNNlgWXILkriJxW9K4XUcq3FQh+6fS3IsMF8
         s9frFMxkTdtlxjwHNdcUF4TbNsUYe5Pmjb/US1pHN/NjiI+81qLmsYLddpt4GuJr9CrK
         2jSDNBEuvmfPWnw9NG7k5aV5p8X3JyLy5Kr8kfBZbGSLxP4aBEeYiyLtNgUz9or9VKyA
         0DVkT7xgQqhfh+CMNb2N410UGN3ypUVBavgKZaeimnQyQzpH+Y+I14bBvOufY0r32wmT
         rd/QYmX5sVvUrA8qfeBJUzVdItzsxnmDFzTX6Yx/eyLKmRRYL7ZQdO+JSjQqSpe+euiq
         7UjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210994; x=1796815794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cA+AXHPlzrlPFiLh4YMdzB0JNhDptFvGmVgTu9Ygmmg=;
        b=RRbKqOY8a8RC0GHRsgwDaHaABVYVNhZoWAkPHl1JB2rViwVgfuEcXuMbWF+acdTSzG
         ArEkmMhoT14KFJmApBT/pAf57Rz3GbFMVjjp+1sPlNXvH4VFvKnBpQDnhTrhRdbW2WgL
         J72LGXlcx0TFBFoa5+Ujm8JrsUrq6wQERnrZ/U/9rTuHyvtYjOhFSX9mPysbTlTuDekR
         Az+F1fAauxv+gKvc+8rzXy0eYmNGyB8ftrn3t5W0NV3pKi+7faISMTCa+CkJvV+efjw4
         +yLxTfhPtbGmQYNN5t3MdF94Si6sr2YEfVWYoeS2d5+2VqSI3o0xG2SBOb+XzCs51H7d
         ofbA==
X-Gm-Message-State: APuU4Z9w77ufIunlfRa/iW8en6AJKcenwDf8sSqSOaDEa7rXUn7pkePw
	fgsGstzr4aQqRCqhpMgPqQoc/pZ3ViZrrwv9jY9cFg1+xQrPrBI9Mw5yWWgH4Z6m94fsCWHqLBK
	eyFhPPafTf4vX/hwIBzvNySv8Agzton0mCELv/5LijVaqAeahaoZOvMNgYuyGu0c3rzd+c+m7pQ
	==
X-Gm-Gg: AZFdTZdesGiSa+CGkWp/ypdYx42lNNSdw5KvCnF6RRxcU/2WYFbaBerS1U3qZ/hLQ6M
	FXBzSWLU3phQci5NMJiONbnl0NARIvHCNUIigz7SE9kLdDdIl1gh2AaYbIr3TdaKlH4DB+CEuY6
	k+uhFrJfhXAAzA06dxNQWVReju9Fh1uVCzxkbzH59Stp6lny2VI0NSRlZXEQVDdTrKYTRuHNSAr
	Yv5M+vuocTOQjvumVCklMv0NLF6Z/VSepf7MTZ7zhtFR7s2vMgutGZTVr0KCJz4JKZD3bnktE1D
	RI6D0p9sDPxCSZK/x8Y3ZMKpIhZ+PBTCk49HKqqewRxfX5dmzdQ65csi46K6S2dPCSks4BTgaKf
	0NqU8sQWDO7JFGI2tQhJhLbQmFdxSyLMkirrEasihRCrF+4Uh3VgMxz1WjBdceIdyE7xh2aGhXz
	qt4r4=
X-Received: by 2002:a05:6a21:e113:b0:400:78ff:badc with SMTP id adf61e73a8af0-4014db64259mr43785684637.47.1796210994206;
        Wed, 02 Dec 2026 03:29:54 -0800 (PST)
X-Received: by 2002:a05:6a21:e113:b0:400:78ff:badc with SMTP id adf61e73a8af0-4014db64259mr43785650637.47.1796210993647;
        Wed, 02 Dec 2026 03:29:53 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f83dsm21803864b3a.39.2026.12.02.03.29.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:29:53 -0800 (PST)
Message-ID: <40725be7-1891-4c44-8966-489da172d346@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:59:49 +0530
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
Subject: Re: [PATCH v4 3/3] media: iris: add new rate control type MBR for
 encoder
To: Sachin Kumar Garg <sachin.garg@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261116-b4-add_sc7280_mbr-v4-0-636fb6bc8772@oss.qualcomm.com>
 <20261116-b4-add_sc7280_mbr-v4-3-636fb6bc8772@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261116-b4-add_sc7280_mbr-v4-3-636fb6bc8772@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX/Ub7VLMTNxXh
 YMuRYeKKz9u7J25XilblKtmrVBlIX1gDAsz2JiTZRBrePHYV+jOnTtXpevfyS/ZZfGri3ObiprO
 Oj+5T3G/hK03qDzt+lH3Rw6Ua8NyOrY5JRDLxsvGjc12aWcqv3DgmHp6EQAq8VFslUPKe5thwZy
 0hzpbDukfSG9ddNIbncNkcghEOkJTJ0vRm/CnwElkMay7iBkqZlXH6TbW2mEYie3SzrEuE558n7
 LzyeIQc/JhCjAigXXf0Ajl5JWjQUg+bdCoLDc7x5XLxkZr7erkYnvYiRBwOkhFYhQbvTYaFBBUi
 wJroIwYFyIs07qmFikJ5GL/W2QzjKivRh6wwCq1TdvnYac8UQ+njOmNU3v//f38na7hSi6Vwb6Q
 M9ALkh91x+78l6mnoroJDbNOILKP4YOeLAKjqkqa8/GA5738TiQZWJ4aASyX4CSe8iu6X6OKY+3
 8AX2u96xrPb3R7knz0g==
X-Proofpoint-GUID: upYL5OHI7h0FTY1UY51nrkX7foOWticr
X-Proofpoint-ORIG-GUID: upYL5OHI7h0FTY1UY51nrkX7foOWticr
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b100133 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Zy0x1iM4sA0llQ3JAVYA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX6o1WXGII3RRQ
 dvRvTHhR/iClff2it8U6YvYSqZwbWWZC4CvFWr5dU+d6AKd+ywVk1jOwxtOXiXrClqDB9+RmaOQ
 sS2U/7xP2eZi9oj4G3I5xJuKCcEWDng=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

On 11/16/2026 10:35 PM, Sachin Kumar Garg wrote:
> Add support for the MBR rate-control mode on the encoder.
> MBR has no corresponding V4L2-spec definition, it is exposed as a
> Qualcomm IRIS vendor-specific control rather than a generic
> bitrate-mode value.
> 
> Implement the V4L2_CID_QCOM_MBR_RATE_CONTROL boolean control, defined
> in include/uapi/linux/media/qcom/iris-config.h, to enable it. When
> set, the driver programs the firmware with the MBR rate-control mode,
> taking priority over V4L2_CID_MPEG_VIDEO_BITRATE_MODE when both are
> client-set. MBR only applies when frame-level rate control is
> enabled, and V4L2_CID_MPEG_VIDEO_BITRATE_PEAK is not used in this
> mode.
> 
> MBR is currently supported only on sc7280. Rather than duplicating
> the encoder capability table per platform, add a mbr_rc_supported
> flag to struct iris_platform_data, and merge in a small
> platform-specific capability table containing only the MBR cap for
> platforms that support it.
> 
> Signed-off-by: Sachin Kumar Garg <sachin.garg@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c      | 108 +++++++++++++++++----
>  .../platform/qcom/iris/iris_hfi_gen1_command.c     |   1 +
>  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |   1 +
>  .../platform/qcom/iris/iris_hfi_gen2_defines.h     |   1 +
>  .../platform/qcom/iris/iris_platform_common.h      |   2 +
>  .../media/platform/qcom/iris/iris_platform_vpu2.c  |   1 +
>  6 files changed, 95 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index 4f2633bbb49f..b86dd11f7293 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -6,6 +6,7 @@
>  #include <linux/math64.h>
>  #include <linux/types.h>
>  #include <media/v4l2-mem2mem.h>
> +#include <uapi/linux/media/qcom/iris-config.h>
>  
>  #include "iris_ctrls.h"
>  #include "iris_hfi_gen1_defines.h"
> @@ -163,6 +164,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
>  		return SLICE_MAX_BYTES;
>  	case V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB:
>  		return SLICE_MAX_MB;
> +	case V4L2_CID_QCOM_MBR_RATE_CONTROL:
> +		return MBR_RATE_CONTROL;
>  	default:
>  		return INST_FW_CAP_MAX;
>  	}
> @@ -314,6 +317,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
>  		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_BYTES;
>  	case SLICE_MAX_MB:
>  		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB;
> +	case MBR_RATE_CONTROL:
> +		return V4L2_CID_QCOM_MBR_RATE_CONTROL;
>  	default:
>  		return 0;
>  	}
> @@ -352,6 +357,17 @@ static const struct v4l2_ctrl_ops iris_ctrl_ops = {
>  	.s_ctrl = iris_op_s_ctrl,
>  };
>  
> +static const struct v4l2_ctrl_config iris_mbr_rate_control_ctrl_config = {
> +	.ops = &iris_ctrl_ops,
> +	.id = V4L2_CID_QCOM_MBR_RATE_CONTROL,
> +	.name = "MBR Rate Control",
> +	.type = V4L2_CTRL_TYPE_BOOLEAN,
> +	.min = 0,
> +	.max = 1,
> +	.step = 1,
> +	.def = 0,
> +};
> +
>  int iris_ctrls_init(struct iris_inst *inst)
>  {
>  	struct platform_inst_fw_cap *cap = &inst->fw_caps[0];
> @@ -385,7 +401,11 @@ int iris_ctrls_init(struct iris_inst *inst)
>  			goto error;
>  		}
>  
> -		if (cap[idx].flags & CAP_FLAG_MENU) {
> +		if (v4l2_id == V4L2_CID_QCOM_MBR_RATE_CONTROL) {
> +			ctrl = v4l2_ctrl_new_custom(&inst->ctrl_handler,
> +						    &iris_mbr_rate_control_ctrl_config,
> +						    NULL);
> +		} else if (cap[idx].flags & CAP_FLAG_MENU) {
>  			ctrl = v4l2_ctrl_new_std_menu(&inst->ctrl_handler,
>  						      &iris_ctrl_ops,
>  						      v4l2_id,
> @@ -428,6 +448,38 @@ int iris_ctrls_init(struct iris_inst *inst)
>  	return ret;
>  }
>  
> +static const struct platform_inst_fw_cap inst_fw_cap_sc7280_only_enc[] = {

Nit: this table is selected by mbr_rc_supported, not by platform, so a
name like inst_fw_cap_mbr_enc would be clearer.

> +	{
> +		.cap_id = MBR_RATE_CONTROL,
> +		.min = 0,
> +		.max = 1,
> +		.step_or_mask = 1,
> +		.value = 0,
> +		.flags = CAP_FLAG_OUTPUT_PORT,
> +	},
> +};
> +
> +static void iris_copy_enc_caps(struct iris_core *core, const struct platform_inst_fw_cap *caps,
> +			       u32 num_cap)
> +{
> +	u32 i, cap_id;
> +
> +	for (i = 0; i < num_cap; i++) {
> +		cap_id = caps[i].cap_id;
> +		if (!iris_valid_cap_id(cap_id))
> +			continue;
> +
> +		core->inst_fw_caps_enc[cap_id].cap_id = caps[i].cap_id;
> +		core->inst_fw_caps_enc[cap_id].min = caps[i].min;
> +		core->inst_fw_caps_enc[cap_id].max = caps[i].max;
> +		core->inst_fw_caps_enc[cap_id].step_or_mask = caps[i].step_or_mask;
> +		core->inst_fw_caps_enc[cap_id].value = caps[i].value;
> +		core->inst_fw_caps_enc[cap_id].flags = caps[i].flags;
> +		core->inst_fw_caps_enc[cap_id].hfi_id = caps[i].hfi_id;
> +		core->inst_fw_caps_enc[cap_id].set = caps[i].set;
> +	}
> +}
> +
>  void iris_session_init_caps(struct iris_core *core)
>  {
>  	const struct platform_inst_fw_cap *caps;
> @@ -461,23 +513,12 @@ void iris_session_init_caps(struct iris_core *core)
>  		}
>  	}
>  
> -	caps = core->iris_firmware_data->inst_fw_caps_enc;
> -	num_cap = core->iris_firmware_data->inst_fw_caps_enc_size;
> +	iris_copy_enc_caps(core, core->iris_firmware_data->inst_fw_caps_enc,
> +			   core->iris_firmware_data->inst_fw_caps_enc_size);
>  
> -	for (i = 0; i < num_cap; i++) {
> -		cap_id = caps[i].cap_id;
> -		if (!iris_valid_cap_id(cap_id))
> -			continue;
> -
> -		core->inst_fw_caps_enc[cap_id].cap_id = caps[i].cap_id;
> -		core->inst_fw_caps_enc[cap_id].min = caps[i].min;
> -		core->inst_fw_caps_enc[cap_id].max = caps[i].max;
> -		core->inst_fw_caps_enc[cap_id].step_or_mask = caps[i].step_or_mask;
> -		core->inst_fw_caps_enc[cap_id].value = caps[i].value;
> -		core->inst_fw_caps_enc[cap_id].flags = caps[i].flags;
> -		core->inst_fw_caps_enc[cap_id].hfi_id = caps[i].hfi_id;
> -		core->inst_fw_caps_enc[cap_id].set = caps[i].set;
> -	}
> +	if (core->iris_platform_data->mbr_rc_supported)
> +		iris_copy_enc_caps(core, inst_fw_cap_sc7280_only_enc,
> +				   ARRAY_SIZE(inst_fw_cap_sc7280_only_enc));
>  }
>  
>  static u32 iris_get_port_info(struct iris_inst *inst,
> @@ -524,6 +565,13 @@ int iris_set_u32(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
>  					     &hfi_value, sizeof(u32));
>  }
>  
> +static bool iris_mbr_rate_control_enabled(struct iris_inst *inst)
> +{
> +	/* MBR_RATE_CONTROL takes priority over BITRATE_MODE when both are client-set */
> +	return (inst->fw_caps[MBR_RATE_CONTROL].flags & CAP_FLAG_CLIENT_SET) &&
> +		inst->fw_caps[MBR_RATE_CONTROL].value;
> +}
> +
>  int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
>  {
>  	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
> @@ -537,7 +585,8 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
>  		if (iris_res_is_less_than(width, height, 1280, 720))
>  			work_mode = STAGE_1;
>  	} else if (inst->domain == ENCODER) {
> -		if (inst->fw_caps[BITRATE_MODE].value == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)
> +		if (inst->fw_caps[BITRATE_MODE].value == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR &&
> +		    !iris_mbr_rate_control_enabled(inst))
>  			work_mode = STAGE_1;

CBR forces STAGE_1, but with this change MBR runs in STAGE_2.
commit message explaining why would help.

>  	}
>  
> @@ -758,7 +807,8 @@ int iris_set_peak_bitrate(struct iris_inst *inst, enum platform_inst_fw_cap_type
>  	u32 bitrate = inst->fw_caps[BITRATE].value;
>  	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
>  
> -	if (rc_mode != V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)
> +	if (rc_mode != V4L2_MPEG_VIDEO_BITRATE_MODE_CBR ||
> +	    iris_mbr_rate_control_enabled(inst))
>  		return 0;
>  
>  	if (inst->fw_caps[cap_id].flags & CAP_FLAG_CLIENT_SET) {
> @@ -777,6 +827,20 @@ int iris_set_peak_bitrate(struct iris_inst *inst, enum platform_inst_fw_cap_type
>  				     &peak_bitrate, sizeof(u32));
>  }
>  
> +static int iris_set_mbr_rate_control(struct iris_inst *inst, u32 rc_mode)
> +{
> +	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
> +	u32 hfi_id = inst->fw_caps[BITRATE_MODE].hfi_id;
> +
> +	inst->hfi_rc_type = rc_mode;
> +
> +	return hfi_ops->session_set_property(inst, hfi_id,
> +					     HFI_HOST_FLAGS_NONE,
> +					     iris_get_port_info(inst, BITRATE_MODE),
> +					     HFI_PAYLOAD_U32_ENUM,
> +					     &rc_mode, sizeof(u32));
> +}
> +
>  int iris_set_bitrate_mode_gen1(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
>  {
>  	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
> @@ -786,6 +850,9 @@ int iris_set_bitrate_mode_gen1(struct iris_inst *inst, enum platform_inst_fw_cap
>  	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
>  	u32 rc_mode = 0;
>  
> +	if (frame_rc && iris_mbr_rate_control_enabled(inst))
> +		return iris_set_mbr_rate_control(inst, HFI_RATE_CONTROL_MBR);
> +
>  	if (!frame_rc)
>  		rc_mode = HFI_RATE_CONTROL_OFF;
>  	else if (bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_VBR)
> @@ -813,6 +880,9 @@ int iris_set_bitrate_mode_gen2(struct iris_inst *inst, enum platform_inst_fw_cap
>  	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
>  	u32 rc_mode = 0;
>  
> +	if (frame_rc && iris_mbr_rate_control_enabled(inst))
> +		return iris_set_mbr_rate_control(inst, HFI_RC_MBR);
> +
>  	if (!frame_rc)
>  		rc_mode = HFI_RC_OFF;
>  	else if (bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_VBR)
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index 47e9147a9b6d..50d38fe89792 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> @@ -621,6 +621,7 @@ iris_hfi_gen1_packet_session_set_property(struct hfi_session_set_property_pkt *p
>  		case HFI_RATE_CONTROL_VBR_CFR:
>  		case HFI_RATE_CONTROL_VBR_VFR:
>  		case HFI_RATE_CONTROL_CQ:
> +		case HFI_RATE_CONTROL_MBR:
>  			break;
>  		default:
>  			return -EINVAL;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> index 6981e6e84fd8..33c238a1c9bb 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
> @@ -132,6 +132,7 @@
>  #define HFI_RATE_CONTROL_VBR_CFR		0x1000003
>  #define HFI_RATE_CONTROL_CBR_VFR		0x1000004
>  #define HFI_RATE_CONTROL_CBR_CFR		0x1000005
> +#define HFI_RATE_CONTROL_MBR			0x1000006
>  #define HFI_RATE_CONTROL_CQ				0x1000008
>  
>  #define HFI_H264_ENTROPY_CAVLC			0x1
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
> index 2b8b057d35a9..cac2f3225754 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
> @@ -64,6 +64,7 @@ enum hfi_rate_control {
>  	HFI_RC_OFF		= 0x00000003,
>  	HFI_RC_CBR_VFR		= 0x00000004,
>  	HFI_RC_LOSSLESS		= 0x00000005,
> +	HFI_RC_MBR		= 0x00000006,
>  };
>  
>  #define HFI_PROP_RATE_CONTROL			0x0300012a
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..c150dbb559f0 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -211,6 +211,7 @@ enum platform_inst_fw_cap_type {
>  	SLICE_MODE,
>  	SLICE_MAX_BYTES,
>  	SLICE_MAX_MB,
> +	MBR_RATE_CONTROL,
>  	INST_FW_CAP_MAX,
>  };
>  
> @@ -348,6 +349,7 @@ struct iris_platform_data {
>  	u32 num_vpp_pipe;
>  	bool no_aon;
>  	bool no_rpmh;
> +	bool mbr_rc_supported;
>  	u32 wd_intr_mask;
>  	u32 icc_ib_multiplier;
>  	u32 max_session_count;
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu2.c b/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> index becbe3776544..35a5c42c6ab7 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> @@ -132,6 +132,7 @@ const struct iris_platform_data sc7280_data = {
>  	.tz_cp_config_data_size = ARRAY_SIZE(tz_cp_config_vpu2),
>  	.num_vpp_pipe = 1,
>  	.no_aon = true,
> +	.mbr_rc_supported = true,
>  	.wd_intr_mask = WRAPPER_INTR_STATUS_A2HWD_BMSK,
>  	.icc_ib_multiplier = 1,
>  	.max_session_count = 16,
> 

As these are only minor:

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
