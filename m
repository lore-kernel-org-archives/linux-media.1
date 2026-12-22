Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922007;
	b=3Wt148H/1vxYOmL0CKypxn7el0n9ARtLbWaoIvOG7eL9g5ktt+r2Zc0rEwL6DCdGg3V+
	 P4StqBotFmG6cAcEEpv9irnI+FFQIFpVZ7fdwj2zSRT+9GaBaIrqF+Pj5aPjjfcGT9DtI
	 zZwaMXlWU2WJXTmjwZzoE92Xxwd7xb83/nHXKAN83lnrB0ywsridy25id1gyROXQNv7OM
	 +WJZLKsZ8QggSiVlLwVRgrPih544hPiHfWS46wbrb54n010Xv0BLmB+RVFMpbRInqePP5
	 Q+imb6T92uenkLHxxYs1MyFIm6UtUBYhHAJa8gpqRN+9wdkDfKskyPYFySmJu5BEaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=;
	b=vZu0zz+DIZ/KbVuvgEQ/U7+7A7tnnxF4IEEtMWgHXAmWb6q5r+cwAREsn9iysb863wA+
	 2XTIWpeZX/pNVUj18ELjUv05Z5mPEH+/B5sqzlwe9MilEeNFFfLzQ1GsfvDzUy+/6a6wl
	 VbWk7C2FfuDZFTNiaeQuEafoerALbzGn+C1Glwov5eX2GY0S5J2iO5krHqyF2Sh+u8Qc+
	 rtcxOrW5CU2ZS44A5aFukFRdukdB9C2r9675xc4g7dQdT/6qCpemh8SR7HUnMM7tKJik9
	 htF3PjjNZp9l1GJMHsRPdg9Ok1GDN+xFA0L3kyj94nHIN3nRPhWuLQYi2MWTxyjqZkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD610viV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2XHjAD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66159606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66159606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD610viV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2XHjAD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V8Ix1464421
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:46:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=; b=kD610viVg7/gcSBy
	C44IJpzlD/bUn/1L63tdaLLNpDuwNeMwUzaUd9Agt/JS/5gVvNXT8lG1GF4EBu0j
	yo17VnVC/bWRD1mNY6vs+yFupraqU5Kku8wN3Bwby7S3B5ba58IkJd3t5WTIPhoK
	IBZlQFwWN3Fgr9Z0tYq6QqXLJB20CGmf8qB5zCrz6OaYu/qR2jRoJ6G5+UGZ7ipa
	eTURo8uzCQN54Fm9Dhy46RGfX8vj9u5e9daFwWYlu6jEZqq7Obndm9DuqivzCwpw
	L1p0e9B5nG9H+gXd94MWCNqOXy8+TqS7jsdX2PswLHq39EQN0EcX+DVWcVUAmAPx
	lqnU9A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s34dn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:46:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso399772a91.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 22:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922006; x=1798526806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=;
        b=PK2XHjADVEJuCGPiQPDYY5Vzy6aBg833PQvDJjQ6wLCDo02oGgES9ZlkcdZ0llQXEB
         76ZQKDhAmtdt2cblwu6TIEWzx7DQzMZyvd+oGhwpZcgbZKYIa+2/QB8Ayz7SI4JKrPO8
         RyixbLg5vtR8nHXXsDRq++XPwhg0ptPOz5mDQxcsInfth6sLAxvuqKYE185quZPcHbVF
         uK8oQZpzwBtzO3qZWaBlBC8MHuKkN8fteRNp8UnLcSJxTpgdWuyW+I+M2LcoNvt2JNGh
         ctb1ybf9HK/uKwRxVRAxJ5COKbbFv+ULsGzAsvrsi+kZbEgMhM7c+KQ8isYQVLQN51fG
         R29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922006; x=1798526806;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=;
        b=bzVtc/LYuFf0YYQsEDPAHD+8o9ZwQWjlKcVaLxYoN4S/fP0oP7Wt3lkXkFJPmVpyp3
         ZEQJr0ec0XIg8zreVBqhZ0Z3KMihMI69VWdW+/X07aZhfx6Dv7sSX+XZw4orfRHqgHOS
         k/hPx2rY4ntaJsxryWLVSi67P4xxyVhoXcrTRC6ivKVOvf2x0W8oqZY0NY/w+VC24T2C
         InH+q8dkni8exvs4GWRJsWaL4HnSfKGAc/6iCMO6oLSlS1so1y5ryhYE/fqTxUG71m7e
         2qGW3JSigcEdRStbEhQ8Tg6724cOmPo+JA+v9+oGFYR6DJmxBjqj8veFcd9lK6WtILW6
         a3FA==
X-Gm-Message-State: AB4q+uHiYNN0HLL4TTZuIfhNYxneOcYfQDLhvBAMskHI1Vm0WlJr11CH
	hNI3lykCs2zDe8L4JXFtgTuOGTRD1w+3A6K4PZT9fwtkyySw2jO/+aAQQkvzL2/4ojFB9TPALQM
	5iPgZTvddCRzgBgt/jmyRwvmk4DBro7K7fS4wdlo0RP8Zimowf+ubmnFecYdx3LWRnQ==
X-Gm-Gg: AZFdTZd+Mmz0tjpxCE0W1izPtv/6CzG73kjMqX6jqG9DgGCoN25/txnqSPmRkBKFqYk
	Fk0cUdzlAIUb/YbWnXm6JQW8oQvMf4CBhw4qncDlIDgoPbZE0URWNUbEcabiRmLbZS8UsejR+Gj
	CqCWIb85p2IoX3vs6doBI25cRgxtM1bnKfxSkSnv0jxdd+CU98e7sWbligu3l5qsTIyyA8mjrME
	IaOs8TPSyFM8RVDVaj+ocinsKZ2c1XelQi2acdHf2R57ccNq1oS4SX7x/f/OlMOda6HcV0pLds6
	ZGotmnuCaR0Vv2QWRrMTEsgZfcXF7R640aNzKW1U8nld4RavTc9qdtrm6lN91AeMb5Nynx4hpC8
	9C7KNChnTzhjOYvygiS6rgqdzbRoU4HYW+WOsgKPeqpCwEEvdpKsv5A68EzAxfBiGB/u5fgPVuY
	1GHWCBDCAZUlif4A==
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr907901a91.62.1797922005854;
        Mon, 21 Dec 2026 22:46:45 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr907884a91.62.1797922005337;
        Mon, 21 Dec 2026 22:46:45 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm5753469a91.0.2026.12.21.22.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:46:44 -0800 (PST)
Message-ID: <c2edaa0f-543b-4d45-af4d-051f5c6d2e2a@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:16:38 +0530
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
To: Bryan O'Donoghue <bod@nxsw.ie>, Bryan O'Donoghue <bod@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
 <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
 <cbb2db67-457d-4c38-b200-b45c810d79f0@nxsw.ie>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <cbb2db67-457d-4c38-b200-b45c810d79f0@nxsw.ie>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX3tb38fa1gPqL
 Q2Ec0A55oJ3S2adglOnBGgIX8erL0ZzNEgRnvvgG5ulEfWvCVjWbTC+0enUZaRgtoiVY1P+2KRt
 x89L6dqHNMBJdWlfCjC9nyUT3Yh9RyIse2RsoJsUJIRwLENyx3j6ZLmCFjcL+9nUfKIg7+pdvNb
 GABmkeFBwQtS6jRA4E1Bew4SWvQ0GJHdiAnPaf/mc/AX8wQWD8b6srCKKMYeIOzASZGB/ZZy5Y6
 lBUtc2u60cnpsIa/hrJCRSEdjYVEWvPqnBdodDAgX7xIYljOHaDyD0oiKYJlzxcuGWNeRqNDbbn
 92SmlHGCYhVB1/u8BXF/zXT7Lqi+GtwPeJIFNdkS+ViZfk+ye+FCAntqrl8gjZgs/fSxIgBSbGi
 nXzOOJ0zKCUxHT02sg5nBG3ZbqL75XVoOKAIjpq6KdHE8LWR1JKaz51M2LAYgyrib+Fj+pxfhuG
 wRP5shjyGxouhnFJp6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXyktIdWrBM98H
 wzevE14AQaOkiJlJsWuPMwr8abYlJOBAQUmz2Fc9lixNnfMIlwqGrrgRia6XXldSEBa8YmJswC9
 44GKi9BNh00oqxAW93mkaLaJMj0N0r0=
X-Proofpoint-ORIG-GUID: 0Tm0HH8xBxP9sx_aLA7kRkil6C5YPUtB
X-Proofpoint-GUID: 0Tm0HH8xBxP9sx_aLA7kRkil6C5YPUtB
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a1cd6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=XJtRj4mt7WzImJDa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EOM3JW6gwmp4ylKL19MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On 12/11/2026 5:56 AM, Bryan O'Donoghue wrote:
> On 11/12/2026 00:18, Bryan O'Donoghue wrote:
>> On 11/12/2026 00:13, Bryan O'Donoghue wrote:
>>> BTW it looks extremely dodgy to unlock the mutex resume and get lock the
>>> mutex and then deinit.
>>
>> Ah I mean this has to be wrong
>>
>> {
>>          int ret;
>>
>>          ret = pm_runtime_resume_and_get(core->dev);
>>
>>          mutex_lock(&core->lock);
>>          if (core->state != IRIS_CORE_DEINIT) {
>>                  iris_fw_unload(core);
>>
>>                  if (!ret)
>>                          iris_vpu_power_off(core);
>>
>>                  iris_hfi_queues_deinit(core);
>>                  core->state = IRIS_CORE_DEINIT;
>>          }
>>          mutex_unlock(&core->lock);
>>
>>          if (!ret)
>>                  pm_runtime_put_sync(core->dev);
>> }
>>
>> static int iris_wait_for_system_response(struct iris_core *core)
>> {
>>          int ret;
>>
>>          if (core->state == IRIS_CORE_ERROR)
>>                  return -EIO;
>>
>>          ret = wait_for_completion_timeout(&core->core_init_done,
>>
>> msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
>>          if (!ret) {
>>                  core->state = IRIS_CORE_ERROR;
>>                  return -ETIMEDOUT;
>>          }
>>
>>          return 0;
>> }
>>
>> struct iris_core {
>>          enum iris_core_state                    state;
>> <snip>
>>          struct mutex                            lock; /* lock for core 
>> related operations */
>> };
>>
>> So... is core->state, the literal state variable for the whole core 
>> protected by this mutex or not ?
>>
>> This code looks pretty racy to me right now.
>>
>> ---
>> bod
> 
> There should be _one_ state transition function whose job it is in life 
> is to own the state transition and it should _require_ holding the lock.
> 
> I realising I'm ranting but nonetheless we have
> 
> - mutex_unlock(&core->mutex);
> - wait_for_system_response()
>    modifies the state for the system, no locking
> - deinit();
>    Takes the lock again, modifies the state
> 
> ?
> 
> I realise its not specifically the bug you're fixing but it highlights 
> some pretty broken locking here, your patch highlights it.
> 
> ---
> bod

Yes, iris_core_deinit() unloads firmware, powers the VPU off and frees
the queues. That is intent, so next open starts clean. I will reword
commit message to say it in v2.

The unlock before wait is needed, as firmware response is handled in IRQ
thread which takes core->lock. The resume before lock in deinit is
needed too, as runtime PM callbacks take core->lock. That order is
already in iris_core_deinit(), this patch only calls it from one more place.

Good point on core->lock and core->state, a proper look of what they
protect would help. Vishnu's unbind and IRQ series are already touching
them, so it may be best to do that as separate series once those are in.

---
Gourav

