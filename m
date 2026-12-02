Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206824;
	b=IrKibgxY3A3PJGo5CMnl9HMB0JARihzO4mQ6AeBKOt5MM+cS5EYuw2XEO0qy1m4JyoxG
	 iZ66bcL/qxeB2Mu0/kHbBZ7jW4T3MFZAOrUdV7K5VkARhlmr/2ACIYdV9xvZzOBQV1lyy
	 Z6zswkwJ9xkX+6sljGAwdo80FAnoxayskZ8w+Zcv3MJoSErLwvnSd94N+rroNROGSYGpI
	 xAvVOkE43Etm/s5JnZpqb8ON57hklCgmLWx1Qomq48ymBnYPEPf/ggDxIMZaIORx/iNEp
	 u4IGUL9SeJnRZgbJOl8wfhfTHNWIAX2DuwFJFc7Rp9EUAmHaJvLNpC4n21A5Z3bJDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=;
	b=KTUfzy+ZAaECKsj3CmaXZ54GTXbneCcdXRCd9CbveXzYwNKgwZfXJ5eD9vvGyXy8dEw6
	 zTKuh/Lif1VUuLQ4X1hFAYbxielP88hEPGFhWUz9UqLvmQV79aezlWhNq7Hz4RseFcwjl
	 ksixIAiqpcCN7itCNlsAvXzbVpJoDqLkgICvqtSoat9Cb3Fe/sVGgqtP5FhcY+W59cIPY
	 kn80tHEN1dATxhK7Tl0oDIHJXJ/GQkmEbBLPpDzCq9hj5H6kYqzCouXbakYWovDrZke/t
	 Fx5hZVKxfhAGihmEO5HjtAhJIpdPVKAyoT4hIqpVlzqJ6hzwPvnwwdxIUh5Rz0jxLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LsCa7j0d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFEMhgQj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12103606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12103606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LsCa7j0d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFEMhgQj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ABEpM3654111
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:20:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=; b=LsCa7j0dAEgkTepl
	/m/y+wRP09YGSTmyL4tg0uD0iaMr5x+4lTSI/fwI8SgcazMMdOAZuhsdTNdZXQPB
	5ckRgRkvmfsycau4B+Y4BhI3XBkOMslk2xEHKWSmd2FnfLFhIfhPFAnBJJSsEwrz
	oQSYEZv7tiK6fL2asl/5u3PZP1jDcumZIYM8aT1DKlY08xIh6eWHAm0N4vetXSE2
	h+/JlK6KzRpL7VJHzchiEZQP237BNwzv/zCXzd6Y2gyWXJs25xVxXDO5zGa7IgIu
	BmRDnUVsFYwDCkyoifHFz4cEQ3D+LllWcWaOLQgCHbbCYKDYTt1D6DSDLBNx6hsn
	XXQqLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx01ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:20:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so4672426a91.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206823; x=1796811623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=;
        b=JFEMhgQjKo1V93W5KACn6GUxkNjhHCD+njTWFiVzBB2rIdW5I/JSuVSiByF6jw5y1/
         Ngdlw/pzzW48CSGkmbaMsnAi9wZHEsr2+oJ4s4oQgk+7qLxldh+olgylgASiGi3LqwSh
         bLfFOrn4Ru3rWaRMCQ6/2tE8X5LrO3u0YK6gKkUgI+CAdAA4g1lgH8hwRrv7uViD/Om3
         9Sp5XTXSlMGEn4HfhjkfLXUf62pdPOrSCHEbJ54jXCcidUqcvv+kGI2o7UI/uJcNQvd7
         ZqtMBXYeww1oJuas4zCPq7cWYMQL3sNa0KtMDPmTrA5cS9+ElB7Z70tGx4f4WQkYTv0u
         pRlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206823; x=1796811623;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=siRpH6qCOmA9ILtkcJHrvVus2MzMaB67LRHOrkd5nbw=;
        b=Hr63adZlJEJ2xaJN/Qm+o9eFdlbtdTt0KzR548nUXFqU2RtCsQ/7sIRh1hsVz8QTzF
         I4rhuv3pna6maYjDJnYvf37imj8bOQcp0qjl7mrHwn5qvBh31/4mtYsP1rKwVcoEUUS4
         upDq6FVZtzvoqSxQY6o5WCQx4u65UdlORQTh+YCHBZ/wAPt6yP6ik/+UMiZlL/qRPtOz
         5FkCxoue9LAF9R/v1LzwbmWbhvMRhZNBbbTgfPdL5K5DZRN1fXzd853dguBgvR3M/9E9
         4eTqrWp7GJLbiabN2IyO9vgObAINXmc9Lb8GL1PBgt/q/UMgPpbonX0+S0CNbvr1a/EV
         Yobg==
X-Gm-Message-State: APuU4Z8FW9R6aOQGAxcZGToYQuTplHhVqZDKsovzgLYbdAgzBCpbpUqZ
	/RBU9OJl8elvzhFNMVwAHV8xY6eQAXGrFru/eatOUfEKZtdFVJ4tlFxW8x4GhBZhKYupe7ZCKH3
	LAXCXDRNtREyjuMuDVp6M9HZrQsIPP/5CMsJQq9B4HoATIsHamRBjZddTH/hpLrT7hA==
X-Gm-Gg: AZFdTZeTFcqC530MmoXyYR2byQSXhH93LI1iYuG10iGSWmJ6ApbHSKTSnNGcAmhi/Xc
	eoc3f/mROvhqs5iaAOhpsu90/WAaMAwEnI4SB59eBiHJ5GOhjKSipXjXU6dtkMYbZQMGb2d3puG
	K2SoWjXg2xHLiMOE7QR3y0mYncQ45djMHOqATTTOHHADFfFUUeGdtxnIe34u4w2TG4Fshg1Sr/e
	LCOwgtsrt0aDAyG3IV3Lis9pByOfrcBo4Rl7/ubPZZqedMHWkVoEx1m1/1xQ7iswqbwbXLFZeW7
	bOFZT4/2LmljE+gXQjgFCizmO2U7jY3L6FhPy5dy6IdOon96bwapgxYP9/NFa1uYJFpOoHT3mUT
	dgqR96I/e1Y3FXXNPiyXWsu2XS/HyifkSVQaVQ6RFYmUBiXZMdGvZUw6clW3SJyq8CDkf8yPiKo
	/IkKE=
X-Received: by 2002:a17:90b:4cd0:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b41c92a56cmr39539100a91.38.1796206822401;
        Wed, 02 Dec 2026 02:20:22 -0800 (PST)
X-Received: by 2002:a17:90b:4cd0:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b41c92a56cmr39539077a91.38.1796206821884;
        Wed, 02 Dec 2026 02:20:21 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm64903805a91.15.2026.12.02.02.20.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:20:21 -0800 (PST)
Message-ID: <b592c467-d995-4cd6-9162-279610142a4a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:50:16 +0530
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
Subject: Re: [PATCH v2 1/2] media: qcom: iris: gen2: subscribe to the picture
 type on the encoder instance
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261125-topic-iris-encoder-fixes-v2-0-fe6af9761f83@linaro.org>
 <20261125-topic-iris-encoder-fixes-v2-1-fe6af9761f83@linaro.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261125-topic-iris-encoder-fixes-v2-1-fe6af9761f83@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b0ff0e7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=IaNzAMV4UltgfAFRP_8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: XJK3PNS3oJnU11-6tTZRxmJ0Ld-ssotI
X-Proofpoint-ORIG-GUID: XJK3PNS3oJnU11-6tTZRxmJ0Ld-ssotI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX7oRTkvYcmYxF
 JTgZbBmkXwRqKBB3skKQakK75Ry5bsBwP4BltXqlUr5LFWYgyVyHhD9JN4HMzL1UbpAy9fRwwWr
 tUiB3pXzkLK3B0pMWhczi2eyAlvk48k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX8Auwo0yMiUxO
 bTff+Q+l4h7FSQlOx2KmKdAOu2spfp/ubywj81IRTYzbEw6tMXU6wlzYWhdjdXJo3loOEMrKb8s
 CGSKKluT2tT/iXoS6LE5i9L4PE4jq5cW4vKPnjoW1s+iXC67orascJEcF8iOwHP2/Hrd0GAmZWp
 LEhai6O5RH6DxD6o8BDCGGFR2uPduB50R+1+tEG4eXTu2DYmurluQAtMeVbxO4Da0c/mY+focRH
 ZS8xaESVC05/5jpqKZxgH2p6YQdiZbgv0+OlC7CUeA4rexmG9yq2BYs4DwoaPH0RvHZzIHyLWes
 SAi8EU+p4+N1B4f8Kt1h51JYgogzi2D93DXPkJkus8H2v/uHEwWB9AHO3XK6ZtTp1uy9peQTyla
 sQ66pIGF16QYQENSu/Sr5qrga2msG54e5ivvC5zOSzL4eeXUpuETac/kWAuCk5hNWihon+TgG0Z
 Ufrnq4uDccSBVVmJlDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On 11/25/2026 3:43 PM, Neil Armstrong wrote:
> The GEN2 iris expects the HFI_PROP_PICTURE_TYPE for the encoded
> buffers, but HFI_PROP_PICTURE_TYPE is never subscribed for the
> ENCODER instance in iris_hfi_gen2_subscribe_property().
> 
> Add the necessary tables along the vdec input and output properties
> table for the GEN2 hardware.
> 
> The tables are aligned with the vdec and downstream iris driver
> implementation subscribing to HFI_PROP_NO_OUTPUT for the input
> queue and HFI_PROP_PICTURE_TYPE for the output queue.
> 
> Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 23 ++++++++++++++++++++++
>  .../platform/qcom/iris/iris_hfi_gen2_command.c     | 15 +++++++++-----
>  .../platform/qcom/iris/iris_platform_common.h      |  5 +++++
>  3 files changed, 38 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79bbd06ef8d2..3b0fb408f05d 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -1906,6 +1906,14 @@ static const u32 sm8550_vdec_subscribe_output_properties_av1[] = {
>  	HFI_PROP_WORST_COMPLEXITY_FACTOR,
>  };
>  
> +static const u32 sm8550_venc_subscribe_input_properties[] = {
> +	HFI_PROP_NO_OUTPUT,
> +};
> +
> +static const u32 sm8550_venc_subscribe_output_properties[] = {
> +	HFI_PROP_PICTURE_TYPE,
> +};
> +
>  static const u32 sm8550_dec_ip_int_buf_tbl[] = {
>  	BUF_BIN,
>  	BUF_COMV,
> @@ -1985,6 +1993,11 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
>  	.dec_output_prop_av1_size =
>  		ARRAY_SIZE(sm8550_vdec_subscribe_output_properties_av1),
>  
> +	.enc_input_prop = sm8550_venc_subscribe_input_properties,
> +	.enc_input_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_input_properties),
> +	.enc_output_prop = sm8550_venc_subscribe_output_properties,
> +	.enc_output_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_output_properties),
> +
>  	.dec_ip_int_buf_tbl = sm8550_dec_ip_int_buf_tbl,
>  	.dec_ip_int_buf_tbl_size = ARRAY_SIZE(sm8550_dec_ip_int_buf_tbl),
>  	.dec_op_int_buf_tbl = sm8550_dec_op_int_buf_tbl,
> @@ -2032,6 +2045,11 @@ const struct iris_firmware_data iris_hfi_milos_data = {
>  	.enc_output_config_params_size =
>  		ARRAY_SIZE(sm8550_venc_output_config_params),
>  
> +	.enc_input_prop = sm8550_venc_subscribe_input_properties,
> +	.enc_input_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_input_properties),
> +	.enc_output_prop = sm8550_venc_subscribe_output_properties,
> +	.enc_output_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_output_properties),
> +
>  	.dec_input_prop = sm8550_vdec_subscribe_input_properties,
>  	.dec_input_prop_size = ARRAY_SIZE(sm8550_vdec_subscribe_input_properties),
>  	.dec_output_prop_avc = sm8550_vdec_subscribe_output_properties_avc,
> @@ -2920,6 +2938,11 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
>  	.enc_output_config_params_size =
>  		ARRAY_SIZE(sm8550_venc_output_config_params),
>  
> +	.enc_input_prop = sm8550_venc_subscribe_input_properties,
> +	.enc_input_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_input_properties),
> +	.enc_output_prop = sm8550_venc_subscribe_output_properties,
> +	.enc_output_prop_size = ARRAY_SIZE(sm8550_venc_subscribe_output_properties),
> +
>  	.dec_input_prop = sm8550_vdec_subscribe_input_properties,
>  	.dec_input_prop_size = ARRAY_SIZE(sm8550_vdec_subscribe_input_properties),
>  	.dec_output_prop_avc = sm8550_vdec_subscribe_output_properties_avc,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index 388a36ff2b07..6131d22c579f 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -1059,12 +1059,17 @@ static int iris_hfi_gen2_subscribe_property(struct iris_inst *inst, u32 plane)
>  
>  	payload[0] = HFI_MODE_PROPERTY;
>  
> -	if (inst->domain == ENCODER)
> -		return 0;
> -
>  	if (V4L2_TYPE_IS_OUTPUT(plane)) {
> -		subscribe_prop_size = core->iris_firmware_data->dec_input_prop_size;
> -		subcribe_prop = core->iris_firmware_data->dec_input_prop;
> +		if (inst->domain == ENCODER) {
> +			subscribe_prop_size = core->iris_firmware_data->enc_input_prop_size;
> +			subcribe_prop = core->iris_firmware_data->enc_input_prop;
> +		} else {
> +			subscribe_prop_size = core->iris_firmware_data->dec_input_prop_size;
> +			subcribe_prop = core->iris_firmware_data->dec_input_prop;
> +		}
> +	} else if (inst->domain == ENCODER) {
> +		subscribe_prop_size = core->iris_firmware_data->enc_output_prop_size;
> +		subcribe_prop = core->iris_firmware_data->enc_output_prop;
>  	} else {
>  		switch (inst->codec) {
>  		case V4L2_PIX_FMT_H264:
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..cf5ae420f646 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -303,6 +303,11 @@ struct iris_firmware_data {
>  	const u32 *dec_output_prop_av1;
>  	unsigned int dec_output_prop_av1_size;
>  
> +	const u32 *enc_input_prop;
> +	unsigned int enc_input_prop_size;
> +	const u32 *enc_output_prop;
> +	unsigned int enc_output_prop_size;
> +
>  	const u32 *dec_ip_int_buf_tbl;
>  	unsigned int dec_ip_int_buf_tbl_size;
>  	const u32 *dec_op_int_buf_tbl;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
