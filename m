Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630945;
	b=bviX5lL/txP98lhlXihXYo8eweWVuZcSlOZv0yNErqwkdTuihZWUHul6llatplh9tmLU
	 VVOykcf8pUF+jyrKTOTSGnzKPxWNe4XhVAnDRJpI+Os0w5dNAeAJHaN8PhQ92JuJcMmVu
	 561s/HwjVjD0J8lFJsrfzj+HJJmIKPT4QDobFc7cC1dk724recgBKC4dDtNHI3Nlz0+F7
	 zZ8tZz10zNMR+dOBa2FWqu6GSFJ+EwfBZGtLyx24Xp3bgmRV0DqQfwbVQotZiLiRh32F9
	 AYsyZRK5SLYrDkgIvUIRgBGl4EdyEdepEpBH6PHxpfV4vR5yiFVxLZLgSmhbkTNjFug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=;
	b=JvSBJ9vjVobOc5XwjkHM0Sv3B940fj/DQl8B5N/vYJZdE4f2YOr77yS1KuNZOKGXeHGd
	 eQuCM1cvcrL22gVUAb56oMX5EM2Svakdw3CXOvvo42LZjpGouWxUExQpCUSriJmJgutgj
	 WNyujqMhzm00pf7UeURuje553OENeWDNzN51U8csgPTboqhHny5mb7noTsfe3BiVgrPCc
	 mdXQ1yezO+zFFYWD2DTdcyFtqm2LuVD9QjslKAINfiucHPaCJqdj7od2MbYvQGPxRnu3v
	 4Pr/PtRsTA4GCfVvNuNidng07eBiO+6DK6JEbYLAErpWFhbtK2h5JeHVOgKwiIl0n2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JEFfXddY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZK6CIpUm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1580606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1580606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JEFfXddY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZK6CIpUm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k7TG2322184
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 08:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=; b=JEFfXddYcVbbfRne
	m956rOZqru07Y+dWLvhNe80965kTUGIYF9UNGiZzMW2yzucHbtyJOIJDd5US7OCw
	l+0N1ZE5hYLbfh8Cr0xGqlvlEn+jxZjFiukUjbPjlrfzIfuCryrhqTnXOEvcCT3o
	hlG5+KiAQhXuPC57vPeTA+6fSShiOjdJiSJh4wdzIRUfqiyXhBuyo+xKtjld6fLk
	ce+lKi/7z5pc2VSjQYcsZpvwP2+tQnNOh6Qfhz7/qmmaMVf3R4rR0qW00Xe1k8Mi
	zfA5yh26I4jo0uIt4pzVBiy5NrcP8+sC0jCWtphCyCmwzcZ9PUmVLvIrJePHWDkW
	4s8TAg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6dx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 08:09:03 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso2660634a91.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 00:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630943; x=1797235743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=;
        b=ZK6CIpUmeH1MXjnPeFzilBTLtSB9LjK4P8zqGUdHLv8Ovgev0wXf6h1IaGga71tNxY
         NyJPhxhQ5dclEig5MTnGRXpwtVP8GvQ0SjpV/Kssef9N5QPdSgsbBToMar8gBM+SAhkI
         sgMdOXpPAJUoO9Z3KZf0y58R1S2iVuLrMdlbE+MyWdovB9Yo3c87MKKV912uqOD3b2XA
         ZNgQa39/SW/n0mk7WbspjRaVDlr1xJlma/Vry4gC0w8zsOwk0CPFuApVZwBNiQ5sAhvp
         q25RGXW2sNqNlcsT1WhoUI9x6l7C/Q3GvYSILWZzue3Oj6I7K4/r9FV6FIfKr0GzTzbw
         TynA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630943; x=1797235743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxl4uYbaFW2GAu31cnUCIyJEh4gSCEdcH8ClgXtbkXU=;
        b=aaPqrNBmhFJ5sQzXlh/GMzVuZFTk7FXcnmPUjfe4hGUBIruamGdDD2nGbrC5xBDq4H
         TQ8A0ILRIW5MDaheZnHxZVZseoXs1Tm0nTZzGubCC5myk06TyIO/nKSRZbepYyoNmsuB
         sGLcf4fLh1Zem9ZvcXCqoF4gurd7qQuYgcXTOGguaN27DUvoy2Thjpn/toQkFYqUWXoY
         fY0ZS4VfVs8hIEoaBHwOVQa5QlfgTvbyz9BX17Hxl3/tJevtU1NktQeY/HnsdLK8r0Kk
         LGM47UZgWmVzXNaEKDKoEQT+FYS8VUq9nRhDspExD3nhgeOF+fDNATAe/8qPjADgaIZS
         FKWQ==
X-Gm-Message-State: AB4q+uHCatW1rgK1EjelF9EX3f3ETv5TdShuFJQMnOokryeRdZxygMh4
	gPkNx5cEqVZV27vAlZ0Oyj6KKeYGwGMUhice16k1ci5yccswm7vGrlTx6E/RD6qtGyaWOa2qbe1
	voCg7qmYWhpI2cP0Ph44CJ08WN/IA+CRZG2atrMzunKK8ZpRt98NZ5SZUfnXy1P5BJQ==
X-Gm-Gg: AZFdTZdNTERUKBvxbKUM7rm9Cd0E8jNlOhSMHIaRl+CdQX/hpmAlZXeALvi8u/sgfJJ
	BPxLci3XHDrp2XUHgfJ1/Jn6y1wA/ZsDWReEWZoiCOInhIigvdU4AI8MSVgwq/C36YCEgkmVfue
	u5FvHtNLIh2NtqkDxAj5iO5Fv3XoeO1kPy6AXYPyD8TG7MghZYaitttFyVIvaugKm9Tv8gwNfGT
	nSDi4h/0AptxAGM3ZhsbcSaaCeCkKX/r6lycBfz2dV2yGU5Pm1Ix8qkUoRokA7QCdSnXqTB3iDJ
	+2Em2/7Nbds386t5VwsriRLfm5280lWXYmpC3SJ11aZeDCiFduvKibIY2OvMs4f7Isf4RLAtqy7
	ubF9+Q20O2IupjyL6MJR9AoOOAPZXC4lVL9swr1kRx1dZp/oHf1WdePLGxWNkrEn5SfrE/yvtVS
	9bAXk=
X-Received: by 2002:a17:90a:e7c6:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b5e0622a1dmr7903708a91.26.1796630943202;
        Mon, 07 Dec 2026 00:09:03 -0800 (PST)
X-Received: by 2002:a17:90a:e7c6:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b5e0622a1dmr7903692a91.26.1796630942657;
        Mon, 07 Dec 2026 00:09:02 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660719esm7116583a91.1.2026.12.07.00.08.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:09:02 -0800 (PST)
Message-ID: <6dd3e21f-11bd-46e2-8643-b48f2748cba4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:38:57 +0530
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
Subject: Re: [PATCH v2 11/13] media: iris: move the encode format list into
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
 <20261204-iris-vp8-v2-11-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-11-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX3/HjMBLhHkbW
 y1EDxspw1cp0ZrVzeVoEpwx2599Qvs8bUEaiG2I9ZAXJo1DDSnRLR/oky+WrQxAPyiAegmpNuGf
 yL2QK+vVr57CbWIe5kFnzjrtu3whAfTMCVxDfh0A/xmjRlI1EIBWa2GY5FKr3vDZnmU4bxrBo6a
 2AGHxcBX4ZXlfb47C9vQuhZzNN/ePhZHFK+/UYFBx3JK9gtl0opIADj5qY5cyMgp1dnf1Evg7mc
 t22sWIqJsUO3OnfKhEa9yQFzHMPPZCNzcN5r4lbWE3ZsN0Gdpt22JcYX3uFbx7YQlVEPKeQSq4+
 2LaAtYBZF3mWJk5TqTjTNO+bmMkzz4Oc9S5anuoJ0Bo5VW4LWVnlkTMNiJZtebgDv8I20d7V3a3
 +j7Mm+lFQ1hOfwQVL7QYOoeT1ycjMDuNok7niM9iDCzg+npSufvBB2H5rgMVDpGdlpMTJytyjIE
 3VEJ/N3klqbpQeEBPvQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b16699f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=PXCjbb6ew0TLStx_VxYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX1PfIWFZfwFn2
 GBTGpELj+boh/h13kNmZaBkigpbg+tm3ZSMB9E43p7i6JEtE4mVYwdXK4a2sGlgwnl6fwKRmgUn
 nszszmPlf1RJgVvnPdJZs2FA1IbORfE=
X-Proofpoint-ORIG-GUID: KtNnJvMVdNtnXI1d2xZ1kve-sgNjwOhe
X-Proofpoint-GUID: KtNnJvMVdNtnXI1d2xZ1kve-sgNjwOhe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070022

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Like the decode format list, the set of supported encode formats depends
> on the firmware generation, but it was kept in the encoder's built-in
> iris_venc_formats_cap[] array. A single static array cannot describe the
> different format sets the same SoC exposes depending on which firmware it
> booted.
> 
> Move the encode format list into struct iris_firmware_data next to the
> decode list, and drop the static iris_venc_formats_cap[] array. Each
> firmware data instance now carries the exact set of encode formats its
> generation supports, so the formats advertised to userspace always match
> the running firmware.
> 
> No functional change: every SoC advertises the same encode formats as
> before.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c        |  9 +++++++++
>  drivers/media/platform/qcom/iris/iris_hfi_gen2.c        | 13 +++++++++++++
>  drivers/media/platform/qcom/iris/iris_platform_common.h | 12 +++++++-----
>  drivers/media/platform/qcom/iris/iris_venc.c            | 13 ++++---------
>  4 files changed, 33 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 613ca0497716..d3f579f43153 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -467,6 +467,11 @@ static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
>  	V4L2_PIX_FMT_VP9,
>  };
>  
> +static const u32 iris_hfi_gen1_enc_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +};
> +
>  const struct iris_firmware_data iris_hfi_gen1_data = {
>  	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
>  
> @@ -477,6 +482,8 @@ const struct iris_firmware_data iris_hfi_gen1_data = {
>  
>  	.dec_fmts = iris_hfi_gen1_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
> +	.enc_fmts = iris_hfi_gen1_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
> @@ -884,6 +891,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  
>  	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
> +	.enc_fmts = iris_hfi_gen1_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8250_vdec_input_config_param_default,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 539e5352763d..604f172797a9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -2126,6 +2126,11 @@ static const u32 iris_hfi_gen2_vpu2_dec_fmts[] = {
>  	V4L2_PIX_FMT_VP9,
>  };
>  
> +static const u32 iris_hfi_gen2_enc_fmts[] = {
> +	V4L2_PIX_FMT_H264,
> +	V4L2_PIX_FMT_HEVC,
> +};
> +
>  const struct iris_firmware_data iris_hfi_gen2_data = {
>  	.init_hfi_ops = iris_hfi_gen2_sys_ops_init,
>  
> @@ -2138,6 +2143,8 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
>  
>  	.dec_fmts = iris_hfi_gen2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
> @@ -2207,6 +2214,8 @@ const struct iris_firmware_data iris_hfi_milos_data = {
>  
>  	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
> @@ -2274,6 +2283,8 @@ const struct iris_firmware_data iris_hfi_gen2_vpu2_data = {
>  
>  	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
> @@ -3165,6 +3176,8 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
>  	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen2_ar50lt_enc),
>  	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
>  	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
> +	.enc_fmts = iris_hfi_gen2_enc_fmts,
> +	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
>  	.dec_input_config_params_default =
>  		sm8550_vdec_input_config_params_default,
>  	.dec_input_config_params_default_size =
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index 5709f6dc2996..a949feb6202f 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -283,14 +283,16 @@ struct iris_firmware_data {
>  	u32 inst_fw_caps_enc_size;
>  
>  	/*
> -	 * List of coded formats supported by this firmware generation, used to
> -	 * advertise decode (bitstream) formats to userspace. This lives in the
> -	 * firmware data because a single SoC can boot either firmware
> -	 * generation, and some codecs (e.g. VP8, MPEG2, AV1) are only supported
> -	 * by one generation.
> +	 * Lists of coded formats supported by this firmware generation, used
> +	 * to advertise decode (bitstream) and encode (capture) formats to
> +	 * userspace. These live in the firmware data because a single SoC can
> +	 * boot either firmware generation, and some codecs (e.g. VP8, MPEG2,
> +	 * AV1) are only supported by one generation.
>  	 */
>  	const u32 *dec_fmts;
>  	unsigned int dec_fmts_size;
> +	const u32 *enc_fmts;
> +	unsigned int enc_fmts_size;
>  
>  	const u32 *dec_input_config_params_default;
>  	unsigned int dec_input_config_params_default_size;
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122..91749e580d5b 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -80,11 +80,6 @@ int iris_venc_inst_init(struct iris_inst *inst)
>  	return iris_ctrls_init(inst);
>  }
>  
> -static const u32 iris_venc_formats_cap[] = {
> -	V4L2_PIX_FMT_H264,
> -	V4L2_PIX_FMT_HEVC,
> -};
> -
>  static const u32 iris_venc_formats_out[] = {
>  	V4L2_PIX_FMT_NV12,
>  	V4L2_PIX_FMT_QC08C,
> @@ -111,8 +106,8 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
>  		}
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
> -		fmt = iris_venc_formats_cap;
> -		size = ARRAY_SIZE(iris_venc_formats_cap);
> +		fmt = inst->core->iris_firmware_data->enc_fmts;
> +		size = inst->core->iris_firmware_data->enc_fmts_size;
>  		break;
>  	default:
>  		return false;
> @@ -143,8 +138,8 @@ static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
>  		}
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
> -		fmt = iris_venc_formats_cap;
> -		size = ARRAY_SIZE(iris_venc_formats_cap);
> +		fmt = inst->core->iris_firmware_data->enc_fmts;
> +		size = inst->core->iris_firmware_data->enc_fmts_size;
>  		break;
>  	default:
>  		return 0;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
