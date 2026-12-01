Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149066;
	b=Z7OrfF/TjVnyZCsYimuji784dAWi+1GUM7D8YBn0G31Fv73Wq+cjI/DwIvK6Rp4+gGif
	 OuAlUnVeXuhYNzLWtPE9TSRKLl2ik99W9WpnCe76+8MHt0ARqI5BsKATd9M/0mpkoa+51
	 oRNGYfb5ZX1GZvciTGDefBVmZupKUF1H+WeM83Via78mP5dYo5hLiGRTTHofdc7OI4IBp
	 XxWK8Xf8VrjjwOoXNUBwmiB4vV1nQ0RqbzTrWj9zLDsNMZou76MgK1rVlnuMHAld6atD6
	 OlEl4KFEF8C4p8fs0CazpDg51HqnYPVpnK7Pm3bOXGakC1Nf6bKhvAtyoZti2AX5k8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
	b=PF7kCsI5THSdjh+LbGf0DpyswhZt4ObYax4cNnfDEDg4sTco5Rn3+l92CwhLoNxY5PBA
	 Mjd0JzWir3BH7cv5iSniegjZzBQ3IrcWPv1jFwyZwqNYBklwVTtvgb91NsOE2dMkNnOr5
	 ALdwyxfedPssELVwBEaOM6vk8dq737lYimA522AWxEklX9td4JvaNJku2eh9o6Vnrs61W
	 GpjacZxBNSVDYJpR0UE7Wmev4aK2KEBkXgJxIwEFXLFy+7sKhSWtn78ArZzXnOrUXI64f
	 7rJKVcmCtQ3Z9ZPPc1yxkzgbvNHBzIJQYXJ7cGYg+D7ScsLQERiHKptEIh0d4gvT5qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LYaO8NZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNImG46A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B34606A32F
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 18:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B34606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LYaO8NZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNImG46A
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lqg085497
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 18:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=; b=LYaO8NZv3Eu0PMub
	pvFdydQGVCJHSXXMxq9JvrK1UcZKKu4NLR5jLrTT4R4mN6ev+mCA9Pg02+BRlXbj
	ZjYGTK74sK1cPWjzasBfy4DNudTkjF2zE6akvMIGku28oU8A0KSWjikb9AoYDPSn
	qoYxHXlNU9jwEYIJPq4OlCbE6v517jOdtshGE2eZAP8h+jbSUlzEqRwrwCt6FF3i
	tu5q4H1S5RO7KJWLDTbG50Thi7pnqpQY9LYBXJ89LfJ6UiMprpeVUt+2RPEzCjcE
	6rnubJzX44DBbW8gFA8OhywPdUkVg33SkthVAq8VpEhrYCB7sR8Tq7rwTexOJynb
	ztGNwg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79xqd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 18:17:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c4e8b81eso740640eec.3
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 10:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796149064; x=1796753864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
        b=jNImG46AAucq+CpFmyuPypLt984E5Bvq+21lBfV9Py2WzQRl9v9R6fD27EFYgyLzil
         r92wCKdxY8vT2QcEBxWcFXsuVHlWkB09kxMylja1K8JM+yqa8Op3bX41ATB6/Wl1MRIe
         6JPv7Oo89Oa6VBvukCYmrgjKcQfsMqS3iXczo2ohn5i+EUlxOhsf1MzrAUgmvYTzefwj
         P/dbcJCWSMp40hVOdnO2SCvxpzjaCzx1Tvf3FdqRE35NXgWSPeWZ0EbIAYF3s4pmRCnZ
         LZlhsQxX0pe5MikQv6WehourCobfZ1HM6CfOsSGg3+pPUcwnL3i3zWTFxVZ7Be9T0K2m
         3dmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149064; x=1796753864;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Q0sR3mIG3a3CWA1rtOtAJTI+QTQVO5MCLbh2yzZ6FA=;
        b=ZvuDRDjvTSG6fw4gJQx7Cm9o3LV/9LSVWGXJc8WAtSynzBRMOwXCnyDDYy415m00WI
         uRvDyBHQu1S1qszr51SaneeFVw0dIttVNrovuVBzESQXfGmBCaol76KRIt9AMiNB6KaA
         qeUxBt41uk5iNSStAO31tD2ivR089vCSYExk5rj5Nwp1OVFZM6f7nUcxkKv8kezwe0fA
         1uHVytlGsRZiqmzYRFO7STekQ7G//XJmkLSKzheGINj+dSzzV8m/c9mYxP8sk7lwts2K
         5Fl2BzAOcplxV0YMcm9tkp2whLQo5agy2KgQB/4tMalKrY2QHyK34mWfSYTTX0IJ/o/+
         r55w==
X-Gm-Message-State: APuU4Z+Ov6+SGAGiW0JezbN1At181k+oG5INTRk5OdHlPExYMoFHBuA3
	A2UfPeKjZ78mq2FZaD2391qAjw4R5A53oZ57DZvxrecliXyc5YVnEAbBOLUbcWXgYZvbnJi8fyz
	cVaC9+0UWZ48z1j3yW1gVYUeFS2mbwrsqZ9INKx9rT6Nxr8ZVLx2do4Ls2PpHRKO2ew==
X-Gm-Gg: AZFdTZfa881TLVoGCCDGs4tNGoZ/4p+sEp6rps1El9OD7lzt8vk9SpM0K6AREsAgwGX
	8nGQDz5kklUGMi7u5OvswFeoq2EgNE0W7Q5ibtRYj+tnjaEk6XmI83191sHbrOyOB09IUuHeqHw
	45eGviegxmnfTmBeSBp57VOV2n5gWHZyhZh8qXVpP5DhMWTrPWwsy6HWvwiSxOpMkenPmiDTIPd
	3fm2uiQa6LcRz9Wva2T10Wll9cLm2/z5j3usWDH5sCK2vmq4NFlheAhrxbgFUwGsxtTVssfEHpe
	uY/pq5zzCwjItn8b8cA/MH0JYTnseirMxe/B5K/61fcvfUaPaPUPigLwUisO/y/ko6sCwSCe1yW
	oQp5zv3+84nErXSi7RtTLIlQzTByHK6zRWE49wjiOpEbLSAga1xTrfVEvwBDqLheV22VNADIGC5
	xSR9BCHu+DG+xpwqsIFjinyWXylCIbYod79cE=
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b5566e72c7mr53515888c88.0.1796149063421;
        Tue, 01 Dec 2026 10:17:43 -0800 (PST)
X-Received: by 2002:a05:701b:4554:10b0:1b5:4596:8371 with SMTP id a92af1059eb24-1b5566e72c7mr53515846c88.0.1796149062779;
        Tue, 01 Dec 2026 10:17:42 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm136182668c88.14.2026.12.01.10.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:17:42 -0800 (PST)
Message-ID: <1fafc346-d7a0-4fcb-b5f8-1aea9ddd29d1@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:17:40 -0800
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
Subject: Re: [PATCH v3 1/3] media: iris: Skip redundant decoder input config
 params
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-1-66c9889def2a@oss.qualcomm.com>
 <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <c87618ea-a42d-4daa-80a4-26280477b0fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX/XI1YZWVdFXL
 0QDBNuV2sMlgwQvTojxp7d4czHW0cFNmCSod2NsBWfhb37vm3FQdBifRYQNnyu49LGO7C/JvtXd
 VcVWa4gQNoDuj9/Ka0uGE9otEyE8/K+2tHRoqSM4Ol/QbJfCU85XrV4jcsYEqxqTMPx0Q9y6u5M
 IGT2c6o2E2pL54riV07zvQMfSrPfrG9izSXzVN1D14NEtf3mqE8NgPi5hWsYaloJsncOqnOr7eI
 hnDHMgwLQaOpq3LQCN/AKg4WCQCneWYwJ94KXbCKyUKag3jwz9p0xMySNa09+TF9aadzf5j1bpe
 j93p+f3NzMHCd4Xd7+XfLOVRZPlezQ2mjWnPh8FGCBZAC6GcHhLHJrGRrM++5y7zHMxueaQdzs4
 YbYnA94OaybuiTvNXtZlxsZ8vVm9Lnm/WydYe+Xm1EOJWdzWmVMPaBItEuJooVF15CdbQgZMjGF
 8IN1VKWSiOuwPu5PGow==
X-Proofpoint-ORIG-GUID: 1CYYgdpVe4iR31KTuCPgOA4A6EIsimSF
X-Proofpoint-GUID: 1CYYgdpVe4iR31KTuCPgOA4A6EIsimSF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX6C82duFJTe36
 QNBHR5gN4V/Iquthn7Bp2ulrwsbTTKBYfSzqqggBAGHiT09QV73PG/wq75nNOieNr/1rUpRxGTn
 S7rTQw11X9ZZsNB3AuGEXBvatZcP7Rs=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f0f48 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Epc6dumJ1TQJ2_HeESsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010072


On 11/30/2026 11:06 PM, Deepa Guthyappa Madivalara wrote:
>
> On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
>> When a decoder session starts, the driver sends the input configuration
>> to the firmware on streamon of the output plane. This includes the
>> aligned frame size and the default property settings. The firmware
>> parses the frames and raises an input port settings change (IPSC) event
>> if the stream properties differ from the programmed values. The capture
>> port is not started at this stage. The driver forwards the event to the
>> client as V4L2_EVENT_SOURCE_CHANGE. When the client then streams on the
>> capture port, the driver resumes the input port, starts the capture port
>> and decoding begins.
>>
>> On a seek, the client stops and restarts the output plane. The driver
>> sends the same aligned input configuration and the other input
>> properties again on the same session, and the firmware raises another
>> IPSC event. No PSC last flag is sent after this, as the stream
>> properties are the same as the ones already running. The client keeps
>> waiting for the last flag and hangs.
>>
>> As per the firmware, the input configuration parameters must be set only
>> once per session, and not on every stop and start of the input port. 
>> Skip
>> sending the decoder input configuration once the input port properties
>> have been programmed, reusing the existing ipsc_properties_set state.
>>
>> Fixes: 025398e9121c ("media: iris: subscribe parameters and 
>> properties to firmware for hfi_gen2")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c 
>> b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> index 388a36ff2b07b..fac61ece177e9 100644
>> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
>> @@ -668,6 +668,7 @@ static int iris_hfi_gen2_set_super_block(struct 
>> iris_inst *inst, u32 plane)
>>   static int iris_hfi_gen2_session_set_config_params(struct iris_inst 
>> *inst, u32 plane)
>>   {
>>       const struct iris_firmware_data *fdata = 
>> inst->core->iris_firmware_data;
>> +    struct iris_inst_hfi_gen2 *inst_hfi_gen2 = 
>> to_iris_inst_hfi_gen2(inst);
>>       u32 config_params_size = 0, i, j;
>>       const u32 *config_params = NULL;
>>       int ret;
>> @@ -693,6 +694,10 @@ static int 
>> iris_hfi_gen2_session_set_config_params(struct iris_inst *inst, u32 p
>>           {HFI_PROP_AV1_SUPER_BLOCK_ENABLED, 
>> iris_hfi_gen2_set_super_block            },
>>       };
>>   +    if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
>> +        inst_hfi_gen2->ipsc_properties_set)
>> +        return 0;
>> +
>>       if (inst->domain == DECODER) {
>>           if (V4L2_TYPE_IS_OUTPUT(plane)) {
>>               if (inst->codec == V4L2_PIX_FMT_H264) {
>
> Reviewed-by: Deepa Guthyappa Madivalara 
> <deepa.madivalara@oss.qualcomm.com>
