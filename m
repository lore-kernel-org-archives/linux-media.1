Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947626;
	b=hVmnXnajpfsYA8rheGjrOvvk5dh0jcQimBGnHYpih9MkXnrvKhhnFo7PRTB9cIeLVK2u
	 BQRlAw2ycBoij6W97mLwfSL2lOHDzzpJiqzcc5ZPT20U/8rxQDBnkhJyHlG/OcSsBo2lI
	 R/bLyBeA9uNty0Gj/Jek/7Ipl+PS4paNl6uljFVCBov1yPF8tYEzLJO/YrnWrmG8GVkf9
	 sgjjkYrQ01P8LpXJgXXVkQzvDlO5+Y+t+Mie/BdQc/+Isft3Q+UixpAH7wLJERVpYk2Jd
	 kfHJtxYOS/Ap5nvhEYt+hKZ/F9zuaTzK2BANed1Au0NRF0QeViKmSPtIJJM4W40cMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
	b=rK57NSl/ZrgL4wyMxNLqXOaoBOEFIpNGZ9t6Nb/nGrqPB3bINJC5QHu+0QfPVj84Ztjk
	 7IKWQKJTOIgx9FzNUmEmziYe2RrCimI23uQ3kIHukfmWUMKbOcmkbJNpy1ezF32cCDEf8
	 vj6u9RD6sbvhfRe/b24vpjr+gWHUvhnMoM0GTEsoxn75+D3OHoaaIonSQn4Pl5d+0gox1
	 moYXzwMWCWFLUFDeLWq1wIeRjRzAFUzpAiXtzEjjyuuVyEEY3mYBysQte8vfohV7gurzg
	 anmKI1ss3Bm6buRUUAEwMPvs7GkiA2N7Bn8YlRh4FD+3jsTaq3yGKW9gGaCBalhysqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8AlDN+d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKXENR1c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4D4606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4D4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8AlDN+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKXENR1c
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAM27n12667645
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:07:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=; b=f8AlDN+dCBEVGLWW
	w3bPkMC4YetvYOjEIXcyGMkp/CnsSetQas4HLUeoc1PWeUhCrH0mmdVSICp7njmR
	1VtKKWnWb22l4wv09sivzQ5eWUnCyWB0HoS6GM5rM0rBX9SW0GBGT9ZyiMRi0a8P
	7re84veyD4Ww4EA3fGkmnis5dldzcmWaGlCs8XSTNSP7s4nxnlMIO3LwdkG+9HfJ
	gtgCYtcRTCPCd1SE/9G5e/fJ8lLVOt9VcyehG971GyZLjogurgvhQAMjMgs+HoLN
	P3b2n/Z2kTLEoIMCfVBP0y/3N2NRar5nPnerZchs9+NU4tIqkGUvuad4QZQ56q0k
	CFUKNg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s3jq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:07:04 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a603517dso31492eec.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947624; x=1797552424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
        b=SKXENR1cfcVyqM3peBlZ6+kwoZQMd91Qp51+m6uDeKkNubDrQM/9rPfbfprXTd/Qzs
         gQUujaaZLk9BFNHvYEab8nUi4Ujg+iVHVBspFcvvWNZQxrBq7zxXP22sC8Z9nghSgM+F
         R6b8KGibYNgVRnDeWZaqVWljn7VU0WLVMgPQPqu9zpN7H3Azh9IgSj8lVY/B+NbkueqP
         C+G23sRmRwWirMt/rHVCCiJUbMTErIrwK3gXRnPCXUou3MLTT69GGRydwA6+PCCu6Y17
         1KWIH/W17KjBvqLtIGBjobRPbC55RNikb7VAad8ExfOnjZJDhz5jmpwAiwgbL01RVVH9
         etfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947624; x=1797552424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hyUiCu7L7rWBxJvChUEJs/W7wLkS+F4bQtGkCQnHO3s=;
        b=s337S0jemoRTLVLkrsQRBW/AG7wYhEBhRSnAZrRK0fXd9l/5xaTT+kuxicKcQhApet
         PcTHDoKG+GqQDS1wLsJZ3Ua7a0S9wG1csuFwFg6JDwKSySBPB08zkAm233SuLQMgE9r4
         xkllmzQMYkuGqBXJkTV+T3xI0TbXGW7Ff4cmwwuJe2wBsj+C/j06OtD3JzDc355LIDvT
         AhO0Pj6ImCkv7XxV5Gw2iJg5mZN7lW30/aE7859iQhJhYNyJsNeKUjtSYOStctDrgbXI
         NMzytDjmCgQzHUy7zyxqJwMvhNyJ7nenc+M6z5wO/RvrRYFhXhqRJumP0CY9LmR04jW6
         /F7w==
X-Gm-Message-State: AB4q+uFTUFBGgKSlGZZH9iVaTLiTcAeKYut8yjey4smjJkUVfl4vqGzk
	BatJ3WgF3cxHuBFTc+o2AqgXQ9QyFx8qgdRwDiaGySfZBaTtHpytsKMaPQGKUS290TIOUVpFXXR
	NZbEvD4lBkuvaOyYNTI33+H+5WJ5M5x0fiXZpTPeQi/DS/VlqJAEUzX7aC2HB3BIobA==
X-Gm-Gg: AZFdTZd+20rC8HLQLLUSSLrh8gHkZIWMxoKfDgKhpOLNf+0tZgz5NZ4n3teb/pdRxE5
	mRb4BSi1JzYMPG2xe+4rWqxUW2YA00PccP+WEaWDVL3yKuFN597ojHa6gdi9+4aFS69akJE5Bp2
	WmroE6jaNMivceZs7SJR/9ubDZ3BMR6S5Vgl1Df5GZoRZGrxEBUEfd2cSCxD2xmLlUZhajjhLgr
	TF5D1ywb0WWOo0lRUHzi948BaJb9gFp5OeDKWW6cXCxXKoYSk4Df2J0yalpnueGsqg8qVT8ER0K
	TeYJLJ1r9A5vgTb12EBRuZVGu5N7a1Y/x/SkaL4vYlycseGgwzAUnpRm9LQ+qszl0RPJT/IAg2w
	ZrMA+VipRCJS9Y3v+HPjj6xi9ZN5NBmlcQ2qYKBCNmAW1b7INHrVFoNgvY7kYITb9MnQAQjksKb
	dw/+DfMuYRxy1iE1jn1x3iDfemv9vL++OJC/0=
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr974333eec.1.1796947624223;
        Thu, 10 Dec 2026 16:07:04 -0800 (PST)
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr974300eec.1.1796947623668;
        Thu, 10 Dec 2026 16:07:03 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e44bb067sm1225614eec.3.2026.12.10.16.07.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:07:03 -0800 (PST)
Message-ID: <d09221e9-9190-48f5-b1cb-4fecd3028113@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:07:02 -0800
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX4wXrZJHNP5zN
 9kG7q9FHLaPlzqjQWKk+2ocyQdRV8A7pAho++CzF3IJR1d7E2RHyNeixpjPWVRHoemTeGYj5zQ5
 NfUA5oh7XcdHa2/E04ftpuOXDe0oG8QSApzvlAJx0kNdsU0D89R3RSqJtB3YOMYrQIXn2OHOiwv
 v51JL26BgVMJcKsWYjlnTH3EFGLnL5Pu0CDO+PfAk+/20PJl0dTuqriVqcVg9S3/RvCE+cmYzqS
 TX7BqAWoX4iHk8NthbatYx7G46NsiKsLH244A1LLn00hN0BC7Fw+hQZx2s3st3D+JJ4EDn3O4EW
 6W1GWtFgfknUnKjLvMDQJGUWTWiJ+iJRkOgAswswfymXHXyuDj/G2QurIBTqWWqYDLJjzR1xmIT
 lHKxV7vWGTc8AzCNSflLalLORLG6CN7QKeDMs5YZ1Wq1Dzj02i2sM1fYx31xrI+yv+v5p8yeYs4
 9mj6eimSdYmw0acqzvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXytQ1BfUaahQD
 c3rjSsAPlhBTOxyNRY6a1Kd6KaRnUimEMd1W/bnR9XXco8QJdkzaz0JbVhKifH1WE/qYD/egr6m
 S86maOd6/w0oW3jaqSyJagFNbc8MsCk=
X-Proofpoint-ORIG-GUID: GLT_GPXZO3OnDPyIPJmfwerfqiyYh2z_
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b3ea9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ybSM81NQoQgaoyN03VQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: GLT_GPXZO3OnDPyIPJmfwerfqiyYh2z_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.
>
> Return -ENOMEM when an allocation fails and free the control handler
> and the formats on the error paths, in reverse order of setup. As open
> now frees the formats, drop the free from the encoder instance init so
> they are freed only once.
>
> Cc: stable@vger.kernel.org
> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>   drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>   drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>   3 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 0dd33ff447bb0..2c7d173ebd0b8 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>   
>   	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>   	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
> +		return -ENOMEM;
>   
>   	inst->fw_min_count = 0;
>   
> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
> index 2f2c56bf9122c..0be34d63ea022 100644
> --- a/drivers/media/platform/qcom/iris/iris_venc.c
> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>   
>   	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>   	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
> -	if (!inst->fmt_src || !inst->fmt_dst) {
> -		kfree(inst->fmt_src);
> -		kfree(inst->fmt_dst);
> +	if (!inst->fmt_src || !inst->fmt_dst)
>   		return -ENOMEM;
> -	}
>   
>   	f = inst->fmt_dst;
>   	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..b99375d7138cf 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>   	else if (inst->domain == ENCODER)
>   		ret = iris_venc_inst_init(inst);
>   	if (ret)
> -		goto fail_m2m_ctx_release;
> +		goto fail_free_fmt;
>   
>   	ret = iris_add_session(inst);
>   	if (ret)
> -		goto fail_inst_deinit;
> +		goto fail_free_ctrls;
>   
>   	inst->fh.m2m_ctx = inst->m2m_ctx;
>   
>   	return 0;
>   
> -fail_inst_deinit:
> +fail_free_ctrls:
> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
> +fail_free_fmt:
>   	kfree(inst->fmt_src);
>   	kfree(inst->fmt_dst);
> -fail_m2m_ctx_release:
>   	v4l2_m2m_ctx_release(inst->m2m_ctx);
>   fail_m2m_release:
>   	v4l2_m2m_release(inst->m2m_dev);
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
