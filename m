Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630412;
	b=X4pW1uW2IdUIIj+c1OJASj+xohjV3RYDHLAZ0LXrSlqUV4qetUvUBxwqee6YLiYioCr9
	 2ufMOJ9n9QS3/N1Sle7vaiFlBvtyAfe84dzHofIQlVOTLi6m+c9NS66MGJDRxkUV3FyfH
	 14hRgYCEMRQFmK/fJPlg89HLZaoSiiW7bkZ3Y5VRmobhwJ1/o4orT9x/FLu6hup6AOYO7
	 yM8UJPKWiBGFvLA3G7WbTMuPU1dkAa+CumhxbquwSgNYQgQmL0apkTLzxCfB5PA8XsSCx
	 4uGgdOaNWy3eUm+ce7XIAS+T6rBX90pxAx2yD0xVjYfyYgmqIfPTVQuWkgssCk7c7Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ci3aD5/B/1PZ6+4zZLktBCK6RNxHGol2yAFHyAnVS/8=;
	b=aUZLs+BPPROv1pYm5QUWBUe+z0v8Pn5+GyhunlwDhX/4IWJh7Tlx7ANBSYzV2L2Pr8er
	 X5UkeWCeK5hbKyyg6S8OLRyOgeDmCttWs9uClj/IbfEVLXRj4R9fUkhJVwJziR1m5x+kW
	 a7JMwev1SyxonZXNvdMGH/ZgkwwCuGyc1wTE4GvaeU+TiyKnhp9bmeLiMqtxpGYyUhlcr
	 R9m/SL4PdErsbVPMpEz7DS3KRxFJTKthfXgZE8aReKuWQ4u0JUtZrR17eSsv7DHDONeyf
	 P8Deyyq90IFI3IKTJfFVyOCjaOAUiayJCZZeFqU5NPBFhd0m/r8eP8gRjgg4xUWoERQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bS/1T+pb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OCq2qG14;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3844606A324
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3844606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bS/1T+pb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OCq2qG14
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jx8V2933073
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 08:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ci3aD5/B/1PZ6+4zZLktBCK6RNxHGol2yAFHyAnVS/8=; b=bS/1T+pbhwrthSXn
	EKt1zHn+CYC8pGHzDXkOkdXRwzNl+hRVN4+cDNv65zgl6mdDKSrDEzUEgAf5sxZz
	gvxP/zvE3cP6Z0/MtFOOjLk7ozCeeMnlqAkZ4qS8Kam84FVQp2Q6HO/rxkFT4ciO
	PVEs2jnrblOHS7t/7Q5aYakQiIjF3g9kHm83XwBUFINc6+MtyChEfrnlK9Hy4WoZ
	vlW9Tkh0yt7ofqaqc+QxcY7xQQCXci0ZlH4Rd0qtdyTfdxpxIdOQ+NjL4M/W0Gos
	Kk6wL8H5c8nKLWdItyHcM+BcjF96Y42mMh/5IFJeG6f9LsT1sHniEvTrG/2y7mjr
	sID3+Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6fhr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 08:00:10 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so1936078b3a.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 00:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630410; x=1797235210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ci3aD5/B/1PZ6+4zZLktBCK6RNxHGol2yAFHyAnVS/8=;
        b=OCq2qG14XL2G0zTdAQIhIrpUnJJK1By1YILZpq/OONxtWRi/zRSAOkbySCdGnMIPbM
         R4BTCGJigzNsVmHR9BJSE7Vb5y0vmHP7cQl/Z9Gc1/TvkGuMVZ4QoVFpfHOBLIcU+16+
         8dDqHGtTp0KOu7dAYy+ZHc+z6RXtzNl4r7c1jvaRTyRHyem+Jgd9cjeOfIwbKooSTc2x
         kePphRKKu51mw7OZ/2JP+BS85IQoM2s8CTSz9tEjlFF4KRaewWYIkudwwhozl32O0x+0
         sfTtZdBaEhrVUPiBFQ0fLt1YicFG3oLpTVOMZ2q2kPkR3WitAZ+A0zN764WQ7woqcBud
         8+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630410; x=1797235210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ci3aD5/B/1PZ6+4zZLktBCK6RNxHGol2yAFHyAnVS/8=;
        b=A33RtVDnhBdhy5bljTjtsMLOwk3BShAaVv80EjoiZq4D9cymNnyeJaoRberuMw5Eu8
         PnCh0EIbAecRI1UfAcIFehGOtKoivS2A3hzOI2t4P/63Z2C+wNwJ7hRTFGv1aTjD2uOY
         oO7/9qBw7UBHAX0U/9mQnAwRsDgFqzUgcYKF28Z3GIFuKHriaykZ9bY+8IZ7krxMLY07
         dFwXH9wQDM50Fhi80RzNVotS7KM1tSsYBBk0Whn5Py7wWk+O8i0hqRJo8o7ZCh3RetDg
         FqCBHAVzF3a5H6wtuz77XyCfIQf4ECWwp3RYGD3SiJa+/odJS9XI+g+BnvgzGbUYgUxE
         M/rA==
X-Gm-Message-State: APuU4Z/tw//y9Q+r6MZnEdXTpMB4SgS+vIRQmItiPMCo0c9FMxOZjOol
	WfIybyy2PuntMcqjCZwXw/RNUqjjqHt5gsQgHPAiJNJL9VwD7nvGOUHxZJStYjV0A2nTwNhc8YX
	IcY3zYdbWIf1cQW96ZYj9ubQvryyhX3UKi69ssQJku422HGby5hZFKr4Y7OGEJSIWSQ==
X-Gm-Gg: AZFdTZcauJ0jqFPg293VhFJAKt7IkY3ooGzP+xLfWk8WePMSs1/IYLqb5PTZCIlcrVB
	xq4XpKjNXjXAVUw5n4u2UJmzopt/Q2g0oP00ZuypS6Umme7xlz8sqBuOYF1Cmt5nlZ1VOW8sxpD
	8HR7K3s7xMVvjhH/O8PaeiNIMkDysfZzCab6JOkL5qFPqUk2U6PfLPpk1U9+cASTS+E25JyDeMX
	poXkxoo5YkCqIfethiGk1xYNdmyscRjdq5FnpkGjtuI4KahdtA3bNUgjaM6ymt+57MIqPC7AAVO
	8NAjlRZ+c3FhCPqIaxOzLRs3I8ioJCjLVadpJGCcne3RXDq6mB1Hhl0DW9AoOiBQoQGstJJ6ICJ
	2IpwuCmnTDemRUTIT7X4U3kbgToigF9jQXHC4uwY8aGs6AY0zMwuScij4gdwe26pB1ZNxGS2Tvp
	bO5wE=
X-Received: by 2002:a05:6a00:4199:b0:89e:3742:3e16 with SMTP id d2e1a72fcca58-8de2cd40f63mr8767171b3a.18.1796630409629;
        Mon, 07 Dec 2026 00:00:09 -0800 (PST)
X-Received: by 2002:a05:6a00:4199:b0:89e:3742:3e16 with SMTP id d2e1a72fcca58-8de2cd40f63mr8767148b3a.18.1796630409122;
        Mon, 07 Dec 2026 00:00:09 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0d48f9ddcsm1888377b3a.53.2026.12.07.00.00.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:00:08 -0800 (PST)
Message-ID: <5d61eb61-5bbc-4610-bfa7-2019c0b5db58@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:30:04 +0530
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
Subject: Re: [PATCH v2 06/13] media: iris: move the decode format list into
 the firmware data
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
 <20261204-iris-vp8-v2-6-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-6-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX/j8ybO8/oE96
 wpJ4DAQJJK7jDgjRs2/GYFF+UZrmi8N7HrhBl1TxlL7jHQ2PG6sIUzJy8BZJBWKpDztkQyK39wn
 85hPYwv64C8Ni41zeC0TXkDtaZvOu3M=
X-Proofpoint-ORIG-GUID: kNyJK3ew76UFb2Kvn3urKBNmo1nTdmpQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXwk4IoguWKpce
 4ZmAsENuqj19rglsYIfYqWSzwu6qrlapwSOJiTrqsra2ZWXz9J3IqtJANVYi3J6VfdVs2dX2XO2
 EpvUTSmkM7wXltyr8mqrhgYGbld5NhvIraEavUW1nPorW2pFQlJupiCYxreJJ0WicqO+lzPustK
 YT5POnQQgMV22ZPYim70wHe28q0+hsrSpt8EF/7HSUoEh3msVDu5uIXeZDjdc6sl99iMynQlh56
 5gAGmJXpeppzLEeKfr6gPSdzOsEEjO7z+jy+/kSGeHDRjWsrOGTBEaH/VVbYvhRETQeO1ZAUsOy
 Mq8JDwL2iocqBFffIM5jWfnBLsy4VhwtSRy5gerqb3dyo+yjwaMMuK23HfHYToUMTqHn2vB0LVT
 eRVTzxLNgXV/QikSR8xA9dEs3PrNXizS2ewT3a2U6QBqd9YUHkF9e7PtahNFfa4QPsgXhDbhIUT
 9esUqMrb9WXyr9bDcdA==
X-Proofpoint-GUID: kNyJK3ew76UFb2Kvn3urKBNmo1nTdmpQ
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b16678a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=bZRDqqDsdo9wEwWo7h0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The set of supported coded formats depends on the firmware generation:
> a single SoC can boot either Gen1 or Gen2 firmware, and some codecs are
> only supported by one generation. The decode format list was however
> kept per-SoC in iris_platform_data::inst_iris_fmts, which is too coarse
> to express this - a per-SoC list cannot describe the two different format
> sets the same SoC exposes depending on which firmware it booted.
> 
> Move the decode format list into struct iris_firmware_data, which is
> already selected per firmware generation, and drop the per-SoC
> inst_iris_fmts field. Each firmware data instance now carries the exact
> set of decode formats its generation supports, so the formats advertised
> to userspace always match the running firmware.
> 
> No functional change: every SoC advertises the same decode formats as
> before.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 12 +++++++++++
>  drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 24 ++++++++++++++++++++++
>  .../platform/qcom/iris/iris_platform_common.h      | 12 +++++++++--
>  .../media/platform/qcom/iris/iris_platform_vpu2.c  | 12 -----------
>  .../media/platform/qcom/iris/iris_platform_vpu3x.c | 17 ---------------
>  .../platform/qcom/iris/iris_platform_vpu_ar50lt.c  |  8 --------
>  drivers/media/platform/qcom/iris/iris_vdec.c       |  8 ++++----
>  7 files changed, 50 insertions(+), 43 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index c377ae1f84db..4b38af68625e 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -421,6 +421,12 @@ static const u32 sm8250_enc_ip_int_buf_tbl[] = {
>  	BUF_SCRATCH_2,
>  };
>  
> +static const u32 iris_hfi_gen1_dec_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +	V4L2_PIX_FMT_VP9,
> +};
> +
>  const struct iris_firmware_data iris_hfi_gen1_data = {
>  	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
>  
> @@ -429,6 +435,9 @@ const struct iris_firmware_data iris_hfi_gen1_data = {
>  	.inst_fw_caps_enc = inst_fw_cap_sm8250_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_sm8250_enc),
>  
> +	.dec_fmts = iris_hfi_gen1_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
> +
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
>  	.dec_input_config_params_default_size =
> @@ -833,6 +842,9 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  	.inst_fw_caps_enc = inst_fw_cap_gen1_ar50lt_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen1_ar50lt_enc),
>  
> +	.dec_fmts = iris_hfi_gen1_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
> +
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
>  	.dec_input_config_params_default_size =
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79fb74af6ea6..539e5352763d 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -2113,6 +2113,19 @@ static const u32 sm8550_enc_op_int_buf_tbl[] = {
>  	BUF_SCRATCH_2,
>  };
>  
> +static const u32 iris_hfi_gen2_dec_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +	V4L2_PIX_FMT_VP9,
> +	V4L2_PIX_FMT_AV1,
> +};
> +
> +static const u32 iris_hfi_gen2_vpu2_dec_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +	V4L2_PIX_FMT_VP9,
> +};
> +
>  const struct iris_firmware_data iris_hfi_gen2_data = {
>  	.init_hfi_ops = iris_hfi_gen2_sys_ops_init,
>  
> @@ -2123,6 +2136,9 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
>  	.inst_fw_caps_enc = inst_fw_cap_sm8550_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_sm8550_enc),
>  
> +	.dec_fmts = iris_hfi_gen2_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_dec_fmts),
> +
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
>  	.dec_input_config_params_default_size =
> @@ -2189,6 +2205,9 @@ const struct iris_firmware_data iris_hfi_milos_data = {
>  	.inst_fw_caps_enc = inst_fw_cap_milos_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_milos_enc),
>  
> +	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
>  	.dec_input_config_params_default_size =
> @@ -2253,6 +2272,9 @@ const struct iris_firmware_data iris_hfi_gen2_vpu2_data = {
>  	.inst_fw_caps_enc = inst_fw_cap_sm8550_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_sm8550_enc),
>  
> +	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
>  	.dec_input_config_params_default_size =
> @@ -3141,6 +3163,8 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
>  	.inst_fw_caps_dec_size = ARRAY_SIZE(inst_fw_cap_gen2_ar50lt_dec),
>  	.inst_fw_caps_enc = inst_fw_cap_gen2_ar50lt_enc,
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen2_ar50lt_enc),
> +	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
> +	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
>  	.dec_input_config_params_default_size =
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 6318dbaab7e8..30cfa3d793b2 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -278,6 +278,16 @@ struct iris_firmware_data {
>  	const struct platform_inst_fw_cap *inst_fw_caps_enc;
>  	u32 inst_fw_caps_enc_size;
>  
> +	/*
> +	 * List of coded formats supported by this firmware generation, used to
> +	 * advertise decode (bitstream) formats to userspace. This lives in the
> +	 * firmware data because a single SoC can boot either firmware
> +	 * generation, and some codecs (e.g. VP8, MPEG2, AV1) are only supported
> +	 * by one generation.
> +	 */
> +	const u32 *dec_fmts;
> +	unsigned int dec_fmts_size;
> +
>  	const u32 *dec_input_config_params_default;
>  	unsigned int dec_input_config_params_default_size;
>  	const u32 *dec_input_config_params_hevc;
> @@ -340,8 +350,6 @@ struct iris_platform_data {
>  	const char * const *controller_rst_tbl;
>  	unsigned int controller_rst_tbl_size;
>  	u64 dma_mask;
> -	const u32 *inst_iris_fmts;
> -	u32 inst_iris_fmts_size;
>  	struct platform_inst_caps *inst_caps;
>  	const struct platform_inst_slice_caps *slice_caps;
>  	const struct tz_cp_config *tz_cp_config_data;
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu2.c b/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> index 923898067540..5b3518935aba 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> @@ -43,12 +43,6 @@ static const struct iris_firmware_desc iris_vpu20_p4_gen1_desc = {
>  	.fwname = "qcom/vpu/vpu20_p4.mbn",
>  };
>  
> -static const u32 iris_fmts_vpu2_dec[] = {
> -	V4L2_PIX_FMT_H264,
> -	V4L2_PIX_FMT_HEVC,
> -	V4L2_PIX_FMT_VP9,
> -};
> -
>  static struct platform_inst_caps platform_inst_cap_vpu2 = {
>  	.min_frame_width = 128,
>  	.max_frame_width = 8192,
> @@ -96,8 +90,6 @@ const struct iris_platform_data milos_data = {
>  	.clk_rst_tbl = iris_clk_reset_table_vpu2,
>  	.clk_rst_tbl_size = ARRAY_SIZE(iris_clk_reset_table_vpu2),
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu2_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu2_dec),
>  	.inst_caps = &platform_inst_cap_milos,
>  	.tz_cp_config_data = tz_cp_config_vpu2,
>  	.tz_cp_config_data_size = ARRAY_SIZE(tz_cp_config_vpu2),
> @@ -124,8 +116,6 @@ const struct iris_platform_data sc7280_data = {
>  	.opp_clk_tbl = sc7280_opp_clk_table,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu2_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu2_dec),
>  	.inst_caps = &platform_inst_cap_vpu2,
>  	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
>  	.tz_cp_config_data = tz_cp_config_vpu2,
> @@ -158,8 +148,6 @@ const struct iris_platform_data sm8250_data = {
>  	.opp_clk_tbl = sm8250_opp_clk_table,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu2_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu2_dec),
>  	.inst_caps = &platform_inst_cap_vpu2,
>  	.tz_cp_config_data = tz_cp_config_vpu2,
>  	.tz_cp_config_data_size = ARRAY_SIZE(tz_cp_config_vpu2),
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
> index e963cb116313..b3d66bd5a937 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
> @@ -50,13 +50,6 @@ static const struct iris_firmware_desc iris_vpu35_p4_gen2_desc = {
>  	.fwname = "qcom/vpu/vpu35_p4.mbn",
>  };
>  
> -static const u32 iris_fmts_vpu3x_dec[] = {
> -	V4L2_PIX_FMT_H264,
> -	V4L2_PIX_FMT_HEVC,
> -	V4L2_PIX_FMT_VP9,
> -	V4L2_PIX_FMT_AV1,
> -};
> -
>  static const struct icc_info iris_icc_info_vpu3x[] = {
>  	{ "cpu-cfg",    1000, 1000     },
>  	{ "video-mem",  1000, 15000000 },
> @@ -109,8 +102,6 @@ const struct iris_platform_data qcs8300_data = {
>  	.opp_clk_tbl = iris_opp_clk_table_vpu3x,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu3x_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
>  	.inst_caps = &platform_inst_cap_qcs8300,
>  	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
>  	.tz_cp_config_data = tz_cp_config_vpu3,
> @@ -141,8 +132,6 @@ const struct iris_platform_data sm8550_data = {
>  	.opp_clk_tbl = iris_opp_clk_table_vpu3x,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu3x_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
>  	.inst_caps = &platform_inst_cap_sm8550,
>  	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
>  	.tz_cp_config_data = tz_cp_config_vpu3,
> @@ -181,8 +170,6 @@ const struct iris_platform_data sm8650_data = {
>  	.opp_clk_tbl = iris_opp_clk_table_vpu3x,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu3x_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
>  	.inst_caps = &platform_inst_cap_sm8550,
>  	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
>  	.tz_cp_config_data = tz_cp_config_vpu3,
> @@ -213,8 +200,6 @@ const struct iris_platform_data sm8750_data = {
>  	.opp_clk_tbl = iris_opp_clk_table_vpu3x,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu3x_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
>  	.inst_caps = &platform_inst_cap_sm8550,
>  	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
>  	.tz_cp_config_data = tz_cp_config_vpu3,
> @@ -251,8 +236,6 @@ const struct iris_platform_data x1p42100_data = {
>  	.opp_clk_tbl = x1p42100_opp_clk_table,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_vpu3x_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
>  	.inst_caps = &platform_inst_cap_sm8550,
>  	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
>  	.tz_cp_config_data = tz_cp_config_vpu3,
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
> index 43460b82ae77..59b5460dd3b9 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
> @@ -25,12 +25,6 @@ static const struct iris_firmware_desc iris_vpu_ar50lt_p1_gen2_s6_desc = {
>  	.fwname = "qcom/vpu/ar50lt_p1_gen2_s6.mbn",
>  };
>  
> -static const u32 iris_fmts_ar50lt_dec[] = {
> -	V4L2_PIX_FMT_H264,
> -	V4L2_PIX_FMT_HEVC,
> -	V4L2_PIX_FMT_VP9,
> -};
> -
>  static const struct bw_info iris_bw_table_dec_ar50lt[] = {
>  	{ ((1920 * 1080) / 256) * 60, 1564000, },
>  	{ ((1920 * 1080) / 256) * 30,  791000, },
> @@ -100,8 +94,6 @@ const struct iris_platform_data qcm2290_data = {
>  	.opp_clk_tbl = iris_opp_clk_table_ar50lt,
>  	/* Upper bound of DMA address range */
>  	.dma_mask = 0xe0000000 - 1,
> -	.inst_iris_fmts = iris_fmts_ar50lt_dec,
> -	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_ar50lt_dec),
>  	.inst_caps = &platform_inst_cap_ar50lt,
>  	.slice_caps = &iris_ar50lt_slice_caps,
>  	.tz_cp_config_data = tz_cp_config_ar50lt,
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 0dd33ff447bb..737ccad68314 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -83,8 +83,8 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
>  
>  	switch (type) {
>  	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
> -		fmt = inst->core->iris_platform_data->inst_iris_fmts;
> -		size = inst->core->iris_platform_data->inst_iris_fmts_size;
> +		fmt = inst->core->iris_firmware_data->dec_fmts;
> +		size = inst->core->iris_firmware_data->dec_fmts_size;
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
>  		if (ubwc->ubwc_enc_version) {
> @@ -118,8 +118,8 @@ static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
>  
>  	switch (type) {
>  	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
> -		fmt = inst->core->iris_platform_data->inst_iris_fmts;
> -		size = inst->core->iris_platform_data->inst_iris_fmts_size;
> +		fmt = inst->core->iris_firmware_data->dec_fmts;
> +		size = inst->core->iris_firmware_data->dec_fmts_size;
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
>  		if (ubwc->ubwc_enc_version) {
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
