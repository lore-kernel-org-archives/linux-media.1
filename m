Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861488;
	b=A7dt/We0H1TdXkwsGI7qdkalzaA/+ASGfV8DcmViaMOXNEv0VFQeDrR3nXziE2Rvhndn
	 2QU5yNldAtCejz7G2LcgNre1ymhxgtyiCPBKJQWIVRNS5IMmlGumDoX0aCzsjKA+HS5NC
	 NRpP3jLljCkS9QQ62YVO7sPAz/1f+iGqbR1kOZldp2I5vTjxq6cWeH4D3cIGFZc7By5+Z
	 i+uyCxExHXJxp6D1fL0l876ly39QnYchwurYQSsZOj35jpqZbGifPFhw03AI6y9H7EuIf
	 NAolXtLn1pyOmZYqWBiCAjAwejStfQ7L5XcCfU9+Mi8VNiMZCGB6oedW2SOYpSs4QVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=;
	b=Zqhb3aR7ErgDgxuruYuj/gYTp4oKHjR+ZNGrQJXQOIUzTWdt98VHTwosfB+o3JU4hBUE
	 w8P5d5e6q6YIONqvhx72iJ9NVXBRPFJ4/551u5QqJZf/7dvEAqDjGjFXtau2L4sKrnXuI
	 XvljIFJiZKSbfIcvjQ6gcKgjTbhgegMgHqhmSgdsdvvkJd2PF0uvvK+rLr2j5JrboTwps
	 2t3S9H37bFed5RHcpc0/Brg677J0WVAW7MlsQdkFsVWdlD4nM0bOtWQ1eXzL46d6O+QUg
	 ONbyilWN3g9l8igaq6m8KSen+UtjN5zvXNWmhl9G+n13zrFKSxtu1rIqGjQ22Cgj53g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt2fc7JS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qt3+YVGm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3111606A336
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 13:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3111606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pt2fc7JS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qt3+YVGm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBhurG435807
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 13:58:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=; b=pt2fc7JSpKxmDGiw
	jNyoXrGoLPXZl9XFSgrPDD0wDpTSwcURysIENSn63SN6LoKd+0K9Xq0hMjyNe3oT
	6EbEElhzxdgVxuivHx0wVips6523WbkniJGLAKH6nlrA0EspNky2wvg4PNxXb6OB
	zwULCJNW6tYrso2Lv+D57YBbqLB3avnBgD9BSxWQ6NzuL6jdhgEB5+hia+RSflDp
	CyIN7BKm4w23nptEvUvI7fbzo3EDacm2JoxszTHbRGiRd7iGA1zIeHn9LqXGii4p
	BKywHsV5j9vb2os/UU/TXU5edIIjU3gpo9fqJzoqqvUOZk0344aLze2i84Xa9zYL
	h2plOw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8d3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 13:58:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so6207687a91.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 05:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861486; x=1798466286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=;
        b=Qt3+YVGmh8fHoqsCfXdN84CSGRU4g3Fi57TRDyPTjuEqdcMVSEs7S706Q6l6aeqlsn
         TXXVGoWIpXrQJ8uVWgS/KbIFwA2F78vfxEfLpAKrrF67Dfd6ZyrmiazU+9ErTkvSrKd4
         qgR96kTrPMhNs4fft7v7EI0RkE3aw05so89oZX2wAs5b8xB6mkxZrfeOpMqDXYS3PYKB
         0JrXzHOG1DXAfOyyaU6pHqjBQxKnI/MjZALas3RLQnK9nxHMlKzF6MEljn1DRNsx08Eg
         TKAgNnjaXXrIAyqqwy2Sj6bKqz3vmOMKC8MA/R67C6ftRyBGnmUEzQ6PgIPdW+4XRjyw
         Ph6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861486; x=1798466286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8Z6mj3LznUM8kpxKeC/24u61KjEZnJBKVKDUcSoAj0=;
        b=uGDqqh63/6BAPRpaVCEMKsD/fZwcmCrMoy9nppcNCQ/NyFgLezKegqnK2C4EUqFYGn
         dB+TXr0ikBx57xpYi6LHm4iboSS/g55DjyOBJAHKDldqrB4AL8lZvkavSjuAWMOXJ0FB
         Fr0twPruclBKhsBOUUfd5bCogV1Bpe4/e3VXLWPzLTiSQIQ2AVSsaBRSVeLCHR7pg7FH
         f+7ud/gKDzXAtRd5c5vHaAykkGXWGVX/l8kggJdJsmWMVJzU+8tVKyVUfxcz3Rn+M4x4
         IblXPyw9NbW39xpOVxT9wHE59FkIt4f2iyqCXqjjYrSnveN8U/poX8ZhwepTAofvlH4y
         ipGA==
X-Gm-Message-State: AB4q+uFvt6jN/c6kMDhvIYD7k8sLpoLfpqWf3QK0o4IPyp4Ti1+vdldW
	aNyqmF3DSZbcf+pvq2c92OCtagRCc9wo/j9CKoI0hdtau67KSthKYUK8AIlSnEeb9fH8Tgk/ycD
	0SFIUE7ihwWfW/0ZfTmIvNsIVxMsJ0GwzgPuQDXpkqUCYJBxqdSbYBS6dTE5EE/l6OQ==
X-Gm-Gg: AZFdTZe3Xi5JlILTHx2RC4z2sPBCBKzxL8/IeXBONV3jrRrf6kkfA07A+DguIT52VEX
	bIGpc/NZCgNxcQNUWuvnufu7BlI+SCOca8a4YF6trPzP7uhocBDDmLr3KLSSfmypFfwqsAmFcST
	UKyb03DjWbcUHAmIGNiBwMFV0rNuh/cqYc9ClGtGbe1ChDINWWHjIMVLL7nnV0lszN5qi0BjkKp
	iGGQUb4cUInuv6fVa9uqkWlHWPyLLoWtobyZnqP761tyQ8cbrpIF97wLB/ZwBKy/ko90nx85+aD
	lRn/2V5+yPZTjEhTc1QVBYy0xy40Ivo3K8wHaIzaaFfJF+x8S1MdTSNQhZz73+BeAN2u/lcYVX6
	KJfpE71hhdFtwpKE3E7YmgY77LJ8gEpD76jghdh0aMW8XigmDvKcj6PLhMakabPpVLPIjurRFRE
	tg78CbdBuy0EJZXA==
X-Received: by 2002:a17:90b:52c6:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3b9b7d38df3mr5171225a91.21.1797861485650;
        Mon, 21 Dec 2026 05:58:05 -0800 (PST)
X-Received: by 2002:a17:90b:52c6:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3b9b7d38df3mr5171200a91.21.1797861485120;
        Mon, 21 Dec 2026 05:58:05 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628f8e7sm5570655b3a.48.2026.12.21.05.58.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:58:04 -0800 (PST)
Message-ID: <71082cf0-6385-48b4-873e-4597b66db4f2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:27:59 +0530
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
Subject: Re: [PATCH v3 15/15] media: iris: decode interlaced H.264 on AR50LT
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
 <20261213-iris-vp8-v3-15-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-15-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: g1ZbQZkFFaf17XIsfBLtVVt5obOg3fBX
X-Proofpoint-GUID: g1ZbQZkFFaf17XIsfBLtVVt5obOg3fBX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX2yGkaczW/CVX
 XrqGhxLKnKNNbtESL2Xk0BH2hpA+J24Q6TXAi+27ukCsKF7SgIGty8v3Ywg30Ldj7g+3bARbyYP
 z/i6zEEJGVBRddTBkkM+iB8uvdVxnMlQRLg+gAlIlCUMNbc3Te4SPreNxx9KrFivv7oIj8hDQKx
 FTUmjYqJBdZGtA1Kx+hg43+Vqw5GgzoO/7XVYDDxt3cGLOSMIEcrsFV1+ckoHoZaeXFOX+yoAxZ
 Wo/mrhacdPy1e3lbvCvdzmY2pTTqQgfE4Pxa1MX37zCCk+6QKX/qQdTV9CFE97femh92mj+s0Wh
 9xjPwNstMBkC7+A5VSk7SO4dEdncW0aawO87Q+wPzwbEJQenN8eNKOio8fC1vX5jLiS3pKJnLX2
 aN0Per5XYxgaBRHAopYCK/AnrFPwIbl5B7F19LkstJaer+JnTM4kx0+IKPT8WxasTVrHmZqgMoO
 +T/TsQp/o0UD3BDR85Q==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b29306e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RLanaYcfYbLEjVFZPBgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1lvd6E4eapt6
 smucfhTjVMSkve0vvfQnORHwToF7zhMRMHf0zFtf/aG5jMzv0s1K/MH/EPGrA/uZVUUG5GiMGu/
 hVUOOvES++dM3fXi7cNH8f2V5tNpWvw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> The Gen1 decoder refuses every interlaced H.264 stream at the sequence
> change, because MBAFF and PAFF streams crash the firmware on SM8250 and
> SC7280. The AR50LT firmware doesn't have that problem: with the check
> lifted, RB1 and RB2 decode all 48 interlaced vectors of the JVT-AVC_V1
> and JVT-FR-EXT suites bit-exactly through FFmpeg, field, MBAFF and PAFF
> alike, without a single firmware error, and venus already decodes them
> on the same SoC. GStreamer decodes all of them but the three labelled
> Extended, which it refuses at negotiation.
> 
> Let the platform say whether its firmware decodes interlaced H.264 and
> only refuse such streams where it doesn't. The firmware reports a stream
> as possibly interlaced without telling field pictures from MBAFF or
> PAFF, so SM8250 and SC7280 keep refusing all of them.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c          | 1 +
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 +++-
>  drivers/media/platform/qcom/iris/iris_platform_common.h   | 3 +++
>  3 files changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 8073e98e2a8d..78b84e2a6eb9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -1076,6 +1076,7 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
>  
>  	.query_buffer_requirements = true,
> +	.h264_interlaced = true,
>  
>  	.inst_fw_caps_dec = iris_inst_fw_cap_gen1_ar50lt_dec,
>  	.inst_fw_caps_dec_size = ARRAY_SIZE(iris_inst_fw_cap_gen1_ar50lt_dec),
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index f7b49f22ded1..3bbfa34b8b8f 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -295,7 +295,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
>  	if (event.bit_depth ||
> -	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
> +	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2 &&
> +	     !(inst->codec == V4L2_PIX_FMT_H264 &&
> +	       core->iris_firmware_data->h264_interlaced))) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
>  			event.bit_depth, event.pic_struct);
>  		iris_inst_change_state(inst, IRIS_INST_ERROR);
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index a949feb6202f..5449cac25fb9 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -277,6 +277,9 @@ struct iris_firmware_data {
>  	/* Query buffer sizes from the firmware (pre-Iris HFI Gen1 platforms). */
>  	bool query_buffer_requirements;
>  
> +	/* The firmware decodes interlaced H.264, including MBAFF and PAFF. */
> +	bool h264_interlaced;
> +
>  	const struct platform_inst_fw_cap *inst_fw_caps_dec;
>  	u32 inst_fw_caps_dec_size;
>  	const struct platform_inst_fw_cap *inst_fw_caps_enc;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
