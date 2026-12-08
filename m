Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718299;
	b=tTE54vwwRPniVp8zeoRjFpgd18cEfdghAZeFiOhl7z9A7XONI8CKa9MiEeqhPORwZqyr
	 il8SBQp5ahD5hae5CRwZJackPDCIn9Q3XTLOIrm7dQO1NOihIbRwoNNWFeqQOmbf3gr/S
	 lJFjWSUEBWIz8V7ANN2Gtr8hNLb7qa0NSALiJjLFNWbYQ6KwmXoV0trm2qIkKc1V2+sjt
	 SA9dLyCKzp7uzPd8SzB3LM3g7Gs9g2d0o832X5TuIEjQuAtcczw8sgemNYjR2RzwWpOAS
	 97PI+HokWkZct5qgQd/jexr+6GqmGIgdgLWxCMgIn0q9Im+SSECe/1q6DkT9q3PU/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718299;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
	b=twVdYYsSKhA1ARvHed6HmvuAphmQE2SSpmuqsTVR3tGTpGSceBGk5NEAOhyY6jXiqAvm
	 2ID0nlQcbhpdAtOzffmeD3+V9C6n4B79L6QIrjLPZ8ZJfx0fRxkeHovfgjJeZ0lJf5DFZ
	 YCZfh4U/3jwCqNsUKkoRWAcXT6KaDNHLymNlY0MB0wVLs1BfAiEOgOC0qTqjXv4LB9oPC
	 4yr8SpnDU8JMvwp9Uf86aEI20m2DFef4ZE09H6Bfob+J3vXOZRnnOeb7PBGJHwHgql4XC
	 TFDia3g8UwhyDGOStiPaYEQr5Hmd3kQZUcjLuuW7Tu6DSAdhOERaLC24WHmt6nCe3DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OoFckAHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG6nx9WT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32EC606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 08:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OoFckAHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cG6nx9WT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86BIJk4098356
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 08:24:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=; b=OoFckAHHvn3Dpqk/
	8kN41w8nMjPdj38wcGEYlylyc8a5EA3z6/NTjfgq1kx+2eMqpzGotLxdxd97yxJg
	qyyjxCiAS/GhWSLU5+JaWJ80XukDxdWLTDBtkWkFyfUdziREa+MJMlEjR2f+zhhX
	hBw90T5Z5263gVAIRBNK4E4GdC7QZd6BTuhDkrRAMRICA6SjaTDVQ9OITAN0CNdX
	IqSKfcIRBl2MJ0ifBesvr+y4MvJWWGSbkysSU46fRl+v8kZ6v76SZx3zj8wz+w/K
	bW+iTFOQcYj2dXGuJ29vBupWC/CxMnVZs+2D6YAI/G6MWFb6nxigTLMR4qYameR/
	v21nzA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fj251-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 08:24:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so4399674eec.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 00:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796718297; x=1797323097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
        b=cG6nx9WTzoNNgVkkG7j7av2fnk740mYUjiSYEw98san5B/HCBkC9sWq24Qy94oP1iG
         uQv7iT2cVUZFincXW/nNfXlustoakQPGFe++EEen0KRq6ffTq9Om0H7brO6DzYMYFXfA
         GLi8ttql/4zx4AusKmTlEIyxBakBVfFQEw4NUQhiOri7ywMLI3p6Vwtp2b9cqS4If5Xr
         7Cz2H4MP2KSFfLbY66xphRG4/BlP/0hlButAJHyDofBK/kMaj4jMpjWQItaLxf1n4vsa
         3YzlUtb0WNkI3YGeSPwq7mcW8OGQQDcwvRrpOvzsojh3Me3Bm6ytx/rvVBhi77OOl5Q2
         FZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718297; x=1797323097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LD9BQyo/fLy/X4wFV0Bm9VCzfMlpmB21E3Oh4ns7SYM=;
        b=djR512aXbzr2rBvwf6pBgDzZHRs/E751OcjwLAhJyWHqzgcp9adhoJoTZelW20V/fZ
         q7voP8twKWnqe/2e1ij/TJyc5eRvDuziHNTDnZebIu3eO3sIKsokAMd7sn/a4x2Ec6+C
         F6ChvY5BNZEx5Luxbil0RXiItJpLJHCr3aPZ/qOixvOjM2AY6oN8cIIaCk3Ig0oGi0sH
         wBSEwVvBgc2Eq66GOa629aOB0t1IuKC6bClg4+kd8mql3O33Xau+XE3aymme/34HQNex
         nnu2DFWGLJxOXwC5OW33TtPGnBCJHo9V3CFXwuVTHH/xdas+wBKMAZ1bRGUEoPgi2Fmj
         MDsg==
X-Forwarded-Encrypted: i=1; AL+hErHU2CW0E3+3LMD0t/HUnM/OukFL3s3S/AzOu5VOgIYUzoWmh8nNi5Yfpos6e0cjaJhDnrk42znYHGUfVg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcEQSzf3gnpYrLVBZhUO8GciH2CfVSyx3fHaYK+I0LweXpRCVU
	w6Zkk759GvJ+HM/aBErXED0IxOwV5U9C12n4bOUqPxkybf+zOgNnRlP1CuY56l18FLx5fpf/+6H
	MUey5EuTabP7pga0KF7HBlglXMEcYpRqptiel60PV1XPYNmQPu6ULLkpwA/d/v2t6Yw==
X-Gm-Gg: AZFdTZePaxFHt32wgZB3Z5sG6fjHpgOVoZMm9Ha8RHYVX57raglrhyxc3lTNV2T9yxI
	Xh/h2HMP6tq9O6E7dWsUcXY9IOpdu8Jde0RpaMqnN1W8cwRgl+XgRGyPoV2ya2UfU2i/ggRlcK7
	VhYKf3eiw6M2iCl5/RnJDRjnoTAHdRISbQSXe+yAEU6nUmhVqla7q7OkFVtKA+Hk5VkvZaDI4CK
	3gACOy8jl0sBJbmvZHzxUFh/CT6wQ/ZkIPN+WvbutboJLFFqJlPs3n76yNgPhcFnbSzbnFLsfoz
	11GExnwbs9d5WMIG187dUQoJibVILHbYhIs+bYWqYmRQit4WTzkGUDajUPihlNGjsut1he9Wyrc
	rV3FZpUFcWcshjikWsCYzsM51+zJfoj/7nludqaJ+4+5FHiVb5mqZbatSSNoXINNrFRGKmiAWI5
	dYMn/a
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr18298428eec.22.1796718297035;
        Tue, 08 Dec 2026 00:24:57 -0800 (PST)
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr18298385eec.22.1796718296258;
        Tue, 08 Dec 2026 00:24:56 -0800 (PST)
Received: from [192.168.29.100] ([49.43.193.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm47983447eec.6.2026.12.08.00.24.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:24:55 -0800 (PST)
Message-ID: <2e0b77fb-bd25-e149-2633-c5e6d2a8e8df@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:54:48 +0530
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v4 3/3] media: qcom: iris: Skip register access in IRQ
 handler after power-off
To: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Wangao Wang <wangao.wang@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
 <sAO5m9xSAbBpzFer2WHmcf_c5hxmR-DhJE04u0kxX62DYUWLCES8Zs38XdT1RQ84pAc21C4DHKlcegQm10wYVQ==@protonmail.internalid>
 <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
 <1c36bdee-a3ca-4830-a652-ba669e5eb7f9@kernel.org>
Content-Language: en-US
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <1c36bdee-a3ca-4830-a652-ba669e5eb7f9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 7SKMw8mSrxnmILUs8_esNq3cfgcvKbPv
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17bed9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ea1isw1uPX/JrK11RVs4hw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mKarnd__498ananSBrgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX+WapRYeQA2G+
 ufJtG4eZ44QQ2Jix90pQQQtBq2QvUXFHia7isJ2KSZk32/5dfrmepGl8SfMCQmx8hcxw+bzG/1V
 BQ6PvUa7ka2OlVNYtE8w7lC4kR0A8cY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX065B7D1QMVEi
 5ZcnfkgiymHcQ7NBN9hK7+HbC2Req+X92OKD1uom2DGAPRaYCZ3Dbba8qL37ORcbk80xArXaZJU
 3UaJR/o4KZiyaqW3LLE/cLYWi5RVJ2hqef4u1iyRlzQloR36DucA2LloF5RKgkrtTJ50N3qqqpi
 uTFiDf6Av+bQ1jlzXsm+m6HsIVTY1IptkCKOCvsCQPdb1YJKEweu7AfrdjDN/7T6EL0DQwZZhOW
 mWUwXjPLzFaq3gHfdC65yynsbQgE7NaB3rZRTPkguMKF4Tiv/otIHj2hKXoAQVw0XFOyAPluPpo
 1X57LhB37S8vlZJ5XuxN00+KmS4hbGk367UjHkwQU+tAt0O3sRskCKRPk1fugX52hk2d8IwhrJu
 nDlpixmda2kgvJcrePiCOU3MBao1MKfFanzdyIDuBC3b29P6okID/Tvmj2VYMIPrpiEVtDDo8Mx
 JjlvaG96NmsA/1GdvEg==
X-Proofpoint-ORIG-GUID: 7SKMw8mSrxnmILUs8_esNq3cfgcvKbPv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029


On 12/3/2026 3:07 PM, Bryan O'Donoghue wrote:
> On 03/12/2026 06:59, Vishnu Reddy wrote:
>> The threaded IRQ handler reads and clears the interrupt registers
>> under core->lock. Power-off disables the IRQ without waiting for a
>> queued handler. If the handler is woken and queued around the same
>> time power-off is entered, it runs after the VPU is powered down and
>> accesses the registers of powered-off hardware.
>>
>> disable_irq() cannot be used to wait for the handler. The caller of
>> power-off holds core->lock and blocks in disable_irq() waiting for the
>> handler, while the handler blocks waiting for core->lock.
>>
>> The IRQ is enabled only in power-on and disabled only in power-off,
>> both under core->lock, and it starts disabled due to IRQF_NO_AUTOEN.
>> So the IRQ disabled state tells whether the VPU is powered on. In the
>> threaded handler, check it after taking core->lock. If the IRQ is
>> already disabled, the handler was queued before power-off and the VPU
>> is already powered off, so return without accessing the hardware.
>>
>> Fixes: bb8a95aa038e ("media: iris: implement power management")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> b/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> index ed8d6e0368b4..bbc5d632473d 100644
>> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
>> @@ -3,6 +3,7 @@
>>    * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights
>> reserved.
>>    */
>>
>> +#include <linux/irq.h>
>>   #include <linux/pm_runtime.h>
>>
>>   #include "iris_firmware.h"
>> @@ -98,6 +99,18 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
>>           return IRQ_NONE;
>>
>>       mutex_lock(&core->lock);
>> +    /*
>> +     * Power-on enables the IRQ and power-off disables it, both under
>> +     * core->lock, so with core->lock held the IRQ is disabled only when
>> +     * the VPU is powered off. This happens when the threaded handler was
>> +     * queued and then blocked on core->lock while power-off was running.
>> +     * Bail out without touching the registers of the powered-off VPU.
>> +     */
>> +    if (irqd_irq_disabled(irq_get_irq_data(irq))) {
>> +        mutex_unlock(&core->lock);
>> +        return IRQ_HANDLED;
>> +    }
>> +
> This is a horrible hack.
>
> Just do disable_irq_sync() in your power-off routine before taking a critical
> section ... ?
>
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c
> b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..7ebe513658c64 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -17,6 +17,8 @@ void iris_core_deinit(struct iris_core *core)
>
>         ret = pm_runtime_resume_and_get(core->dev);
>
> +       disable_irq_sync(core->irq);
> +

It doesn't work out here. iris_vpu_power_off() is called from
iris_core_deinit(), runtime suspend, and the iris_core_init() and
iris_hfi_pm_resume() error paths, all with core->lock held. Moving
disable_irq() into iris_core_deinit() alone leaves the other paths
powering off the VPU with the IRQ still enabled, and the next
iris_vpu_power_on() hits "Unbalanced enable for IRQ".

Moving disable_irq() before the lock in each caller doesn't work
either. iris_pm_suspend() only knows whether it will power off after
taking core->lock. In the init error path, dropping core->lock for
disable_irq() lets a concurrent iris_core_init() see IRIS_CORE_INIT
and return success for a core whose init has failed and which is
about to be powered off.

>         mutex_lock(&core->lock);
>         if (core->state != IRIS_CORE_DEINIT) {
>                 iris_fw_unload(core);
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> index 243bd845349fe..dfe2a737b7576 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> @@ -238,9 +238,6 @@ void iris_vpu_power_off(struct iris_core *core)
>         core->iris_platform_data->vpu_ops->power_off_hw(core);
>         core->iris_platform_data->vpu_ops->power_off_controller(core);
>         iris_unset_icc_bw(core);
> -
> -       if (!iris_vpu_watchdog(core, core->intr_status))
> -               disable_irq(core->irq);
>  }
>
>  int iris_vpu_power_on_controller(struct iris_core *core)
>
> ---
> bod
