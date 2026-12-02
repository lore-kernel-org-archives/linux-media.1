Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206768;
	b=OM+q7azJ/+02b+UBh4YRf7H6vFv5LLqVUh4ZIRfqJbFUZ92xdh9ZZPLKZ/Hh9l08jA1h
	 JN0Tk1i5akOiJmfRkc442UIlg2TWReMypCNlCBE0QmUJT6bYKlh/mLoIAJ341Hh7B9fAr
	 nvzwi6a6rz4+4ebnMvu5azo66Uo3vaMsEt5vdWyzdoXGmSPWVQF4xEvJNdwAV/DE/rTtp
	 B/UyRrVf5SuQFVmszQjimKgCLSLwGn0L/aA8ENTRp4zmC19ud+9nbZk1o9niwPiNpM7bw
	 /pb1k1HOowm3AWRmx14TFoLmWxwKny1UXOPEeI47CPaGlINrRIQzjyQKSvvCBXw8p3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ehLnqcIJKtTwmyh7Xtr2pz+MPqQCGryt3c+3rBqcmZ4=;
	b=nKnmg8BBItbNhEFyFJqxNlbPn+wBliW0NydlPKL3fbKWNIVG3ME1N8gaoUm4goZRFMVB
	 90WSAjaSvhtSGOcIz8p05BOwQD+4EGck+oG+gtd1eBciDpGqnZVXm18P7CTQ85SDG1FzL
	 Z0rC9WW4GBhgj6b7+cRHGXElqIuVBpR4x5hTDErsLDISrsA6xTsLlB4/fpThOdnnQ7soj
	 bd8XOmY7IjpXjUar8yMea+6hAKpS4KEZk2K6owWDJ5XvCjS3DkfhDNTDPhfz1CocLnccI
	 qB2pN08bc0buMIDa5UPJ3ztfl5MvOfnvuTTJot8k9Zef9FuvI+TcEBY/fxGGJwqRMqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvYqKU9L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRosXuKU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EC4606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FvYqKU9L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRosXuKU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMLr672570
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:19:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ehLnqcIJKtTwmyh7Xtr2pz+MPqQCGryt3c+3rBqcmZ4=; b=FvYqKU9LsrYBUvDD
	njDZm/6I0fVCgDzmxOXE8EZwoB+rRy+6xTSsOj19skUhRAqKFg3tSzosyy/K9z0s
	310cb4yFbVPHgjag1SyxqOA/OP1mV0UfNfIdqOUJxH/LJ0Kn2ICzzWHT98lKMdpM
	dAU7I2v0rzRC5GPv1NFV2WYq2b6pNOtr7xqNzon710H95CpJUFo5BH22XMsnQkyP
	ZtDaTu7WUwuPkddjWZTN+exRV/wrBIPVkKMxKhRNAON3miAItqQNITuG63uYgpZH
	2Mfpb66gVhu9vbSoXmBJe+KFfNrX076GoOhwID71Et99mhrr76cEFWxqj3ijdwPu
	w/qzxQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm327j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:19:26 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso119176375ad.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206766; x=1796811566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehLnqcIJKtTwmyh7Xtr2pz+MPqQCGryt3c+3rBqcmZ4=;
        b=KRosXuKUp1EopYt+68Zrtq6xvIY8zKq6urhEdGoqkQ7XJ7RfP5vvSWXPYuc2n8HUtM
         eCuMII+il8xSBbD19NefK1De8IxONoIF6srDOu0A41s0t9R4pmV54XkzTrfetB2g025e
         a3aQKkLJZ3dqrrEkAQ3UmtZo2VQCV2koMB7aaItjC70RFZmUAOr4FI4Q+pDR6o48HAko
         X/Rj8aBVLaMyaJh5U9HXLDZeVjWpV+G054dq0NZxCAacZL/5WtQ1kXvxkt6Uc3fQAIOh
         iY3m6t2ZjlffMqaTIcZ+d2QDIDw3QKXHZzdqDDDd1qUo3zqQgPlEpQ2U4n6XxENEMtpr
         yjoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206766; x=1796811566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehLnqcIJKtTwmyh7Xtr2pz+MPqQCGryt3c+3rBqcmZ4=;
        b=sT9LIg/VzLzATJEER7oneZx/1nDnA1Av+auT6qUk950ECPkmBkKiASmT1vHQPlDh33
         zqOcwdcsWqkWY+uqkHKV1QbmmDkreleUZ3cihgTbE0ziQewwByCS3JybrS9jg9CAdYy4
         HpaX+sq4LkmFiYV/JXLT252YYdE0caIE8mhtxwwxUbA/J6APN8Z1deU0rE6tH79LrxaH
         tmlNS+B/hKM1ym4LP7hw+YkR4wh3itXz2a9amLakyw0Vq5FeL/F3gih45L0kQeOIfBL3
         Cd4b/lTPImrak7IqhTT792ErrZzTP7qNRCVW6GLd0NzMAb0AfH2c/1FwfOQK4neuIB3Q
         oq6Q==
X-Gm-Message-State: APuU4Z9GHwJ0B+dGKY5ToMtBTvmtKkh7KkBu7ru4HAfCfWmkey7kbAhF
	4SF2vbcLe8YPn8JJPkZkBcu6aO61leBMpKJMa89lRpfcyxqYBcE6BDAnyPuAgiJcEXYEt94bgMV
	DDmkhl9gBnOnnOZJ/4vyWLxjCFpL17otvDqNWVbrkh7gy/98P8RNttYU9Panb9fk8hA==
X-Gm-Gg: AZFdTZeTLJlTc9tdZaDjziSX+Kv1HJWp/fB+j845xpOzNRBKgjqvcs0Z/jiHPW9phAh
	A1bDrJvjyFJShWcNOgzit4E7eZBL2A0v+6fqeeq25YAA14zza5PCVB7VecW6J9dUVFems6JIHzb
	/Tse9lZcoqpKGCDXyHaeSdC9H805qKjsNMYD+Q2dxhy6+mTWR166CYm3ut6ImuAFfwOjA2gAdSd
	XBfZZEMo8Xi9dD7ZcLcSlezGFhjw6nr/27qHS/9oMEP0Mx1G4MeOEYyax0SiOY0Cunb4Ifql0PH
	BdubyAyAkOy4hm5nskcKByyvysS8/d8TpkcRFiB9P0RdM3MpWPAqB5DSz6UeywCxsVQNwTbvkr6
	X8AqhCH7U1p9fjY/+6pp2lRpL+k1XQ9YGRg5oz/D/hhpBMERPYOCfATC9x1t3O9pLcz5X1kqr41
	aIErw=
X-Received: by 2002:a17:902:fc86:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f12761b541mr151357065ad.1.1796206765584;
        Wed, 02 Dec 2026 02:19:25 -0800 (PST)
X-Received: by 2002:a17:902:fc86:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f12761b541mr151356645ad.1.1796206765007;
        Wed, 02 Dec 2026 02:19:25 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0ff28fda8sm98821145ad.56.2026.12.02.02.19.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:19:24 -0800 (PST)
Message-ID: <e8ede0fc-f7c1-4395-a7fa-ac5e286eb254@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:49:19 +0530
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
Subject: Re: [PATCH v2 2/2] media: qcom: iris: venc: drop operating rate to
 match spec
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261125-topic-iris-encoder-fixes-v2-0-fe6af9761f83@linaro.org>
 <20261125-topic-iris-encoder-fixes-v2-2-fe6af9761f83@linaro.org>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261125-topic-iris-encoder-fixes-v2-2-fe6af9761f83@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX8KnM1/hvcfQH
 SCicwziWwPYBhHs1KzOyyEooJZogeVx4HPTRD9ZY6FPIjbmoRYbrDKLDRkIc8AvQkTA55/EWr6l
 1YQdkTDPz+m1foCh+DrWiBf/mU4VgU0=
X-Proofpoint-ORIG-GUID: htVfR0uLkMBT5ks8eMhCXIMf_bVUbyHl
X-Proofpoint-GUID: htVfR0uLkMBT5ks8eMhCXIMf_bVUbyHl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXw6R6Cm2jUJ4C
 Ag5fmZtwRBJ/wgwUTMdi/UCaw3U1w1H4FhKYoX6dfq4kVC5nNoQpTG4HlVDOlqiMC+Okpjs6dl4
 IyFn5lb12sn3hcMsZkP7qroaWfHuCJH+/pRqX9hzgmY58RnQ2tEOpLGaYh+AFdCaAyFy8GUWHhT
 zSEy2XLR34c8H4kKOf9+KBqryLWDSJ5ZKlYIjJ6wvf0y20U5nwXsaJyGJIjYkYFDVKgr4HVVx9T
 RMmrsAyGLJ9l3ij9OrXAK/OAdO9+mb9qYEgozwLQMZQMIiUs/nmbYrd1KAx8T31KYVKNw/lQScN
 ziXY5KIR5S0FM30lorEjwqlVuXy2OoZBEWvek8mJN5nLMlZPS9CLQN+WA3CtKHnWqtvmro3uqH6
 YJLAkZKGw3ZwJ1gDJ9v+D7VNqZriLxU2TubOkFp2EgR/44ufjn+NhP9kVHCk6OEohC6JWscfnQ6
 QthwGA5k5SDMjKgxHfA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0ff0ae cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=JzkpqZHCnYGDmLc2Iw4A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On 11/25/2026 3:43 PM, Neil Armstrong wrote:
> Per the V4L2 Stateful Video Encoder UAPI documentation:
>   Set the raw frame interval on the OUTPUT queue via VIDIOC_S_PARM().
>   This also sets the coded frame interval on the CAPTURE queue to the same value.
> 
> This implies setting the frame interval on the OUTPUT queue _should_ be
> supported as a single operation, and setting the frame interval on the
> CAPTURE queue can be considered as optional since the S_PARM on
> the OUTPUT queue will set the same frame interval on the CAPTURE
> queue.
> 
> The current iris implementation maps:
>  - inst->operating_rate to OUTPUT
>  - inst->frame_rate to CAPTURE
> 
> Only inst->frame_rate is set to the firmware, and inst->operating_rate
> is used in combination with inst->frame_rate to calculate
> the entire iris bandwidth in iris_check_core_mbps() plus
> returing the frame interval with G_PARM on the CAPTURE queue.
> 
> So per the Documentation, the two major V4L2 Stateful Video Encoder
> client implementation (FFMpeg & GStreamer) only calls S_PARM
> on the OUTPUT queue, leaving inst->frame_rate to DEFAULT_FPS,
> and only setting inst->operating_rate.
> 
> Since inst->operating_rate is currently useless and breaks the
> conformance, let's just remove operating_rate entirely
> and just set inst->frame_rate only with S_PARM on the OUTPUT
> queue.
> 
> The two rate variables were probably added to allow scaling
> the iris OPP to allow faster encode speed, but wasn't yet
> properly implemented and breaks the S_PARM compliance.
> 
> Fixes: 4ff586ff28e3 ("media: iris: Add support for G/S_PARM for encoder video device")
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  drivers/media/platform/qcom/iris/iris_instance.h   |  2 -
>  .../platform/qcom/iris/iris_platform_common.h      |  1 -
>  .../media/platform/qcom/iris/iris_platform_milos.h |  1 -
>  .../platform/qcom/iris/iris_platform_qcs8300.h     |  1 -
>  .../platform/qcom/iris/iris_platform_sm8550.h      |  1 -
>  .../media/platform/qcom/iris/iris_platform_vpu2.c  |  1 -
>  .../platform/qcom/iris/iris_platform_vpu_ar50lt.c  |  1 -
>  drivers/media/platform/qcom/iris/iris_utils.c      |  8 ++-
>  drivers/media/platform/qcom/iris/iris_venc.c       | 58 +++++++---------------
>  9 files changed, 22 insertions(+), 52 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
> index 771269e705d9..8eaeae5aff5f 100644
> --- a/drivers/media/platform/qcom/iris/iris_instance.h
> +++ b/drivers/media/platform/qcom/iris/iris_instance.h
> @@ -59,7 +59,6 @@ struct iris_hfi_session_ops;
>   * @last_buf_ns: start time of received input buffer for current one second FPS window
>   * @frame_counter: input buffer counter for current one second FPS window
>   * @frame_rate: frame rate of current instance
> - * @operating_rate: operating rate of current instance
>   * @hfi_rc_type: rate control type
>   * @enc_raw_width: source image width for encoder instance
>   * @enc_raw_height: source image height for encoder instance
> @@ -107,7 +106,6 @@ struct iris_inst {
>  	u64				last_buf_ns;
>  	u32				frame_counter;
>  	u32				frame_rate;
> -	u32				operating_rate;
>  	u32				hfi_rc_type;
>  	u32				enc_raw_width;
>  	u32				enc_raw_height;
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cf5ae420f646..d346eb668f6a 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -123,7 +123,6 @@ struct platform_inst_caps {
>  	u32 mb_cycles_fw;
>  	u32 mb_cycles_fw_vpp;
>  	u32 max_frame_rate;
> -	u32 max_operating_rate;
>  };
>  
>  enum platform_inst_fw_cap_type {
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_milos.h b/drivers/media/platform/qcom/iris/iris_platform_milos.h
> index 8a45a4aa9e86..e92dac972389 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_milos.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_milos.h
> @@ -21,7 +21,6 @@ static struct platform_inst_caps platform_inst_cap_milos = {
>  	.mb_cycles_vsp = 25,
>  	.mb_cycles_vpp = 200,
>  	.max_frame_rate = MILOS_MAXIMUM_FPS,
> -	.max_operating_rate = MILOS_MAXIMUM_FPS,
>  };
>  
>  #endif
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_qcs8300.h b/drivers/media/platform/qcom/iris/iris_platform_qcs8300.h
> index 3cfecae80d1e..5cab6df0115c 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_qcs8300.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_qcs8300.h
> @@ -16,7 +16,6 @@ static struct platform_inst_caps platform_inst_cap_qcs8300 = {
>  	.mb_cycles_fw = 326389,
>  	.mb_cycles_fw_vpp = 44156,
>  	.max_frame_rate = MAXIMUM_FPS,
> -	.max_operating_rate = MAXIMUM_FPS,
>  };
>  
>  #endif
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_sm8550.h b/drivers/media/platform/qcom/iris/iris_platform_sm8550.h
> index 3c9dae995bb2..46fed17b611e 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_sm8550.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_sm8550.h
> @@ -24,7 +24,6 @@ static struct platform_inst_caps platform_inst_cap_sm8550 = {
>  	.mb_cycles_fw = 489583,
>  	.mb_cycles_fw_vpp = 66234,
>  	.max_frame_rate = MAXIMUM_FPS,
> -	.max_operating_rate = MAXIMUM_FPS,
>  };
>  
>  #endif
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu2.c b/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> index becbe3776544..e31f27fa6a15 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu2.c
> @@ -58,7 +58,6 @@ static struct platform_inst_caps platform_inst_cap_vpu2 = {
>  	.mb_cycles_vsp = 25,
>  	.mb_cycles_vpp = 200,
>  	.max_frame_rate = MAXIMUM_FPS,
> -	.max_operating_rate = MAXIMUM_FPS,
>  };
>  
>  static const struct icc_info iris_icc_info_vpu2[] = {
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
> index 43460b82ae77..aebda855a549 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu_ar50lt.c
> @@ -80,7 +80,6 @@ static struct platform_inst_caps platform_inst_cap_ar50lt = {
>  	.mb_cycles_fw = 733003,
>  	.mb_cycles_fw_vpp = 225975,
>  	.max_frame_rate = 120,
> -	.max_operating_rate = 120,
>  };
>  
>  const struct iris_platform_data qcm2290_data = {
> diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
> index 1096cc4b01c3..6384b4a438b6 100644
> --- a/drivers/media/platform/qcom/iris/iris_utils.c
> +++ b/drivers/media/platform/qcom/iris/iris_utils.c
> @@ -128,13 +128,11 @@ int iris_check_core_mbps(struct iris_inst *inst)
>  {
>  	struct iris_core *core = inst->core;
>  	struct iris_inst *instance;
> -	u32 total_mbps = 0, fps = 0;
> +	u32 total_mbps = 0;
>  
>  	mutex_lock(&core->lock);
> -	list_for_each_entry(instance, &core->instances, list) {
> -		fps = max(instance->frame_rate, instance->operating_rate);
> -		total_mbps += iris_get_mbpf(instance) * fps;
> -	}
> +	list_for_each_entry(instance, &core->instances, list)
> +		total_mbps += iris_get_mbpf(instance) * instance->frame_rate;
>  	mutex_unlock(&core->lock);
>  
>  	if (total_mbps > core->iris_platform_data->max_core_mbps)
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122..7393505087a8 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -66,7 +66,6 @@ int iris_venc_inst_init(struct iris_inst *inst)
>  	inst->crop.width = DEFAULT_WIDTH;
>  	inst->crop.height = DEFAULT_HEIGHT;
>  
> -	inst->operating_rate = DEFAULT_FPS;
>  	inst->frame_rate = DEFAULT_FPS;
>  
>  	inst->enc_raw_width = DEFAULT_WIDTH;
> @@ -174,7 +173,7 @@ int iris_venc_enum_fmt(struct iris_inst *inst, struct v4l2_fmtdesc *f)
>  			return -EINVAL;
>  
>  		f->pixelformat = fmt;
> -		f->flags = V4L2_FMT_FLAG_COMPRESSED | V4L2_FMT_FLAG_ENC_CAP_FRAME_INTERVAL;
> +		f->flags = V4L2_FMT_FLAG_COMPRESSED;
>  		break;
>  	default:
>  		return -EINVAL;
> @@ -396,24 +395,17 @@ int iris_venc_s_param(struct iris_inst *inst, struct v4l2_streamparm *s_parm)
>  {
>  	struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
>  	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
> -	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
>  	struct v4l2_fract *timeperframe = NULL;
>  	u32 default_rate = DEFAULT_FPS;
> -	bool is_frame_rate = false;
> -	u32 fps, max_rate;
> +	u32 fps;
>  
>  	int ret = 0;
>  
> -	if (s_parm->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
> -		timeperframe = &s_parm->parm.output.timeperframe;
> -		max_rate = caps->max_operating_rate;
> -		s_parm->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
> -	} else {
> -		timeperframe = &s_parm->parm.capture.timeperframe;
> -		is_frame_rate = true;
> -		max_rate = caps->max_frame_rate;
> -		s_parm->parm.capture.capability = V4L2_CAP_TIMEPERFRAME;
> -	}
> +	if (s_parm->type != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
> +		return -EINVAL;
> +
> +	timeperframe = &s_parm->parm.output.timeperframe;
> +	s_parm->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
>  
>  	if (!timeperframe->denominator || !timeperframe->numerator) {
>  		if (!timeperframe->numerator)
> @@ -426,18 +418,14 @@ int iris_venc_s_param(struct iris_inst *inst, struct v4l2_streamparm *s_parm)
>  	if (!fps)
>  		return -EINVAL;
>  
> -	if (fps > max_rate) {
> +	if (fps > caps->max_frame_rate) {
>  		ret = -ENOMEM;
>  		goto reset_rate;
>  	}
>  
> -	if (is_frame_rate)
> -		inst->frame_rate = fps;
> -	else
> -		inst->operating_rate = fps;
> +	inst->frame_rate = fps;
>  
> -	if ((s_parm->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE && vb2_is_streaming(src_q)) ||
> -	    (s_parm->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE && vb2_is_streaming(dst_q))) {
> +	if (vb2_is_streaming(src_q)) {
>  		ret = iris_check_core_mbpf(inst);
>  		if (ret)
>  			goto reset_rate;
> @@ -449,12 +437,8 @@ int iris_venc_s_param(struct iris_inst *inst, struct v4l2_streamparm *s_parm)
>  	return 0;
>  
>  reset_rate:
> -	if (ret) {
> -		if (is_frame_rate)
> -			inst->frame_rate = default_rate;
> -		else
> -			inst->operating_rate = default_rate;
> -	}
> +	if (ret)
> +		inst->frame_rate = default_rate;

Before, only operating_rate was reset here, which the firmware never
used. Now it is frame_rate, which is sent to firmware and used for
clock/bandwidth calculation.
Example: application sets 60 fps and starts streaming, then tries 120
fps and mbps check fails. frame_rate goes back to 30 while the firmware
still runs at 60. A failed S_PARM should not change existing setting,
so please restore the previous value instead of DEFAULT_FPS.

>  
>  	return ret;
>  }
> @@ -463,17 +447,13 @@ int iris_venc_g_param(struct iris_inst *inst, struct v4l2_streamparm *s_parm)
>  {
>  	struct v4l2_fract *timeperframe = NULL;
>  
> -	if (s_parm->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
> -		timeperframe = &s_parm->parm.output.timeperframe;
> -		timeperframe->numerator = 1;
> -		timeperframe->denominator = inst->operating_rate;
> -		s_parm->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
> -	} else {
> -		timeperframe = &s_parm->parm.capture.timeperframe;
> -		timeperframe->numerator = 1;
> -		timeperframe->denominator = inst->frame_rate;
> -		s_parm->parm.capture.capability = V4L2_CAP_TIMEPERFRAME;
> -	}
> +	if (s_parm->type != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
> +		return -EINVAL;

Could you please confirm v4l2-compliance passes on an encoder node,
with G_PARM/S_PARM returning -EINVAL on the CAPTURE queue?

> +
> +	timeperframe = &s_parm->parm.output.timeperframe;
> +	timeperframe->numerator = 1;
> +	timeperframe->denominator = inst->frame_rate;
> +	s_parm->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
>  
>  	return 0;
>  }
> 

Regards,
Gourav
