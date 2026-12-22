Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921387;
	b=OxTgjFtKQxmEjHQ/jPbQgeGpYhLwb4Qb0E5Hdyvl/yWjErBIPmmvCrXSOkC+M8/3LB1A
	 i9ivgKrsyH8HouQtVdoz5tWIvsTvcUWtVCICRK9iHyxEXz/fwodnZRv9Uf4argzPJGRyI
	 7c7y7BdUcj5+fHfmSkA66+3WZBD+3Efo2+BUbAq0KIv2oMzuK0vMesQ4o0uEVAtLcXo8v
	 QYPumnK3p71SDgvWa0/n70yKFp3qsgnz7wTuv3oNysmN0LkBwLkDHTZmD9Wj5CISVI1BU
	 la79nYr4beShoaKiVxCHa76Q7P8I/zPq0eD0KZ9uu6PhE1bFYSwgFHgG7ALF8FWRENw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
	b=FWR8sO0xKebFA6u7FgsO3nIoCYQaImYXpFizLkqvqAE61v7/8+ynMGmFEIrl84EK+EZ7
	 4+sDNbo534FROR8vK8DJxeKy38TwNxM8srdk5yPNBwEWQtMrmELWbFfmYf0mN4nyDVfQg
	 BQpEfUOViOlsdmS0Oo0iPHXrQb4OX2UfcYT0hgNRSRLiK4tXNW2xT+De4VRjNzz1hQN6a
	 8GuQcn/41DXdlerO5C0WDA55ggeV9pYwh02Y6cVEmBPI4lLXcV3Rlu1waJ2Vj78hJjvtj
	 y+18ORv+AwvualdfLAHh1liwi0RrFvay62u1fT6BXCoRGD+ImovfOtVJ+l7yh9kD/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRjdPLc4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZunrZH7m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626CE606A337
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626CE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YRjdPLc4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZunrZH7m
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VFBD2818588
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:36:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=; b=YRjdPLc4vWIqkRTX
	9hEX3UOYM//y7Z3xO9pHmYKVTwnVxcwsuWwG98mhONL8v2LKpxif31IlZGH5l8uc
	UUOEKEfF7V8eR9GsrJPS13KDTIB4eLv/tSDS/rD42Vj3x80Yugs/CbXclF4Zkxzc
	pRFMMTEeP4KBEDuvftKOKjo7n9D6PG8ZA+OM2BVXsWZIIVe4Xs5xMzSufHJnmS5J
	5dSyjrRYOy2RZV8VS2SknY4oSXtmgJRl+v08+FT08M1j3fod5/+vetAD/KG1Qged
	EJYx2xgaVPQZ31mLyxIjQtVJN410Ta4C9QH4DgxzBV0DEAs2YtiDKz84dGgmHmqD
	2QrRDg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gebm5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:36:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so8346975ad.2
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 22:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797921384; x=1798526184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
        b=ZunrZH7movUk2aR3JHxjUs9zxJ7/LYaHl+SPAwpVJoFcfZuaVtCI7TyohkrdrD8TnO
         kZeBwU0Hlg36d3yhfBkTJpep3iMxYTgG1T8hhuFAGU03N1NrinWmIOtHV3IJY2juHYMh
         XtoYc133MRJsK1nGKd0x6qK5r5eP3XTSQi5GvqfOhEg4qxTqN5NjrNa5h+W3MXa35eRc
         D2RujuZF7+p40REs+wxgADlve2RD/8rWZqgdoYRNO8/qeKiTdh7vHYqJpQjojE2G/AHL
         uMUEbKj8Ru3kF6WkSPU2sCrp3QDwAWcwFJCowKsoiankb8RpkrSRHTH1sa10zej3zFc/
         yg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921384; x=1798526184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SY8TEBQqIe/j8rdoYZravjzmU8oRm3irRf3gM1EteI=;
        b=eiRakEWlE2civFGqrc1APRo/B335jtwQBtzoaTO0sCoMEpchL/eY/xK9lQ7n852/SB
         +IRrYDt0imp7gFoqY5BNXjjTSlqEsRCiNdsd1HQpSTKdw7k06QDqBFSmVqgvML2AjJgs
         234DJIR7m555M8Lyt8KJGbvHbb8IGWcM5kUodSfce53vwk/bBvPcEDurim6MrK6xLiJV
         cZJx/XR+Wrpc+RlDDaiuRv2YVGIVobmxpdI+VGPOVk77d2g7FckWYlJ3X6jxoZxP71m/
         ZQUPPNovkvFqDCkyNkJSX2UihsBgf5iRImjcxi1eq46UAZdR7Y5NBHwt8GTLYmOqPGq4
         Ly+Q==
X-Gm-Message-State: AB4q+uEWcon7Z4hNN5Vm4KQny5zWjL+2IWJ3OhTtH4ZMkd8640AwoHt2
	vOGHne7X3DNAqRp+Y20XcBoCYsBROWiMeiWXmgqWP2UUumTLqVxB0ElkE/wJgsR6re32wAuzU/7
	i47V2jdLRKNIHJD63bKVYhES8DFZBpxGkMLlj08n9G9hE7vMSLVIaaSm3xdkohofQwA==
X-Gm-Gg: AZFdTZcLZWL54G4uUQsA25pLTo7uz5PQaJ0MGHkffIr+koLkS53ASPiR5ZmnCPpj7as
	7WSQBVBh0jKMvJIPz8wye5i0LqR4cc1rzole0jQ/S+o40seiuEBRLaESs0Gr7rZQv6/D1KNawuN
	Zph+dn01E12o+Ah8aQziVNMOS0adF9iF9oyq6aWNG8L5haSiVxJTbcAGVfd5dtk/705GBwfrU/M
	cvJQkcQ25Wile4B7q1LIGEIcEK0uGxrbcTU6mqChxk1ohcqnYrvZQ0vRI0pJQcaa8P6Zh/KHo+n
	G67/YXUReyfNxQ89fN0KhMXX+7YgBJQUc5VZgNuCu9a9z0d80NwGFu/t4UetS1EaOmyQMUwMN3Q
	UkzyUqLkkdthKjAqD8C1W8OkDut+6u2o3iVN+fb0VT4RtLXe3FpEqFhje6f47Fgtxp9t0nGsnsv
	5/lGNsQ7NvbF2jhQ==
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr10548725ad.36.1797921384173;
        Mon, 21 Dec 2026 22:36:24 -0800 (PST)
X-Received: by 2002:a17:903:2285:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f772375286mr10548515ad.36.1797921383689;
        Mon, 21 Dec 2026 22:36:23 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm5211155ad.44.2026.12.21.22.36.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:36:23 -0800 (PST)
Message-ID: <83ab050e-2b13-4d43-a0b2-f6827b26fe2f@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:06:17 +0530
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
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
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
 <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <d026bf9b-14f4-cf88-cc6a-19add8189aa5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: oX9uFAl9DbVc2D0T82G3o92ntCqDkk-u
X-Proofpoint-GUID: oX9uFAl9DbVc2D0T82G3o92ntCqDkk-u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX8/z5RETvSbux
 XbTlJAoR7CIwayYVbbYuCZ9i8f5lwpCNAlCqlxsBBt2zS4/R7z91PIhAvcAvC2zrfVwnvFK4D/L
 jMSi+RISS7kucq+S0rXU7O3C0MorYzP8mI+oci1fVEROOgWvGD7XLfLX8Q7Luzcn5iC6SiJDXgD
 FIs4hBJY6naK52IBki/dJ+lGHB2RaQO0zXVkkYN7a3jEeVjX1mDzRXXL004cUo+IsGbCc4Hv3pu
 Fc0EJaH5Xh1zvGdKuHfAmu6l3sX5wNbG1zNwYwihEB4bB6Q2UAknQkP7dE8EiKuTmS5lib4M1TI
 CU4ImY+hHnnhM2twL32nAl99SHwlCUsDIx6hm1xBkABWkKtkuAp778i+J5g8DeRMOtFdkx4PuY/
 vDHR4aEM0N8R8JHOXJrltlTcLuK9vcDNm5GzGhDibKKe2tnJCO3+yzuWTTIKSB69Q7RnFmB0lK+
 z09D+4acMmxKDPXRetw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a1a69 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bb5okMkM3QETncN6vBoA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/I3qwxFH/D6a
 5my071+34bcXqqNrgc/zRWcUxoDBnppqo7FaiOM7Qy78Fg5DzrhLhEpC+FKmj580EXxx23lXV0T
 yMawDQEkqtQtV63zh4j/KZxV0melnGE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On 12/11/2026 10:52 AM, Vishnu Reddy wrote:
> 
> On 12/3/2026 3:52 PM, Gourav Kumar wrote:
>> The decoder instance init uses the format structures right after
>> allocating them, without checking for NULL, so a failed allocation
>> crashes when a decoder node is opened. The open error paths also leak
>> memory. If the instance init fails after the formats were allocated,
>> they are not freed. If adding the session fails, the control handler is
>> not freed.
>>
>> Return -ENOMEM when an allocation fails and free the control handler
>> and the formats on the error paths, in reverse order of setup. As open
>> now frees the formats, drop the free from the encoder instance init so
>> they are freed only once.
>>
>> Cc: stable@vger.kernel.org
>> Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
>> Fixes: 33be1dde17e3 ("media: iris: implement iris v4l2_ctrl_ops")
>> Fixes: 397ebadcbc21 ("media: iris: reject open() when the session limit is reached")
>> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
>> ---
>>  drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
>>  drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
>>  drivers/media/platform/qcom/iris/iris_vidc.c | 9 +++++----
>>  3 files changed, 8 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
>> index 0dd33ff447bb0..2c7d173ebd0b8 100644
>> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
>> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
>> @@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
>>  
>>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
>> +	if (!inst->fmt_src || !inst->fmt_dst)
>> +		return -ENOMEM;
> 
> This introduces a memory leak on the partial allocation failure path. If one
> of fmt_src or fmt_dst is allocated successfully and the other allocation fails,
> the successfully allocated object is not freed before returning -ENOMEM.

It is freed by caller. When the instance init fails, iris_open() jumps
to fail_free_fmt, which does kfree() on both fmt_src and fmt_dst.
kfree(NULL) is a no-op, so whichever one was allocated gets freed there.

> 
>>  
>>  	inst->fw_min_count = 0;
>>  
>> diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
>> index 2f2c56bf9122c..0be34d63ea022 100644
>> --- a/drivers/media/platform/qcom/iris/iris_venc.c
>> +++ b/drivers/media/platform/qcom/iris/iris_venc.c
>> @@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
>>  
>>  	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
>>  	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
>> -	if (!inst->fmt_src || !inst->fmt_dst) {
>> -		kfree(inst->fmt_src);
>> -		kfree(inst->fmt_dst);
>> +	if (!inst->fmt_src || !inst->fmt_dst)
>>  		return -ENOMEM;
>> -	}
>>  
>>  	f = inst->fmt_dst;
>>  	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
>> index 05aab6e3005d5..b99375d7138cf 100644
>> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
>> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
>> @@ -221,20 +221,21 @@ int iris_open(struct file *filp)
>>  	else if (inst->domain == ENCODER)
>>  		ret = iris_venc_inst_init(inst);
>>  	if (ret)
>> -		goto fail_m2m_ctx_release;
>> +		goto fail_free_fmt;
>>  
>>  	ret = iris_add_session(inst);
>>  	if (ret)
>> -		goto fail_inst_deinit;
>> +		goto fail_free_ctrls;
>>  
>>  	inst->fh.m2m_ctx = inst->m2m_ctx;
>>  
>>  	return 0;
>>  
>> -fail_inst_deinit:
>> +fail_free_ctrls:
>> +	v4l2_ctrl_handler_free(&inst->ctrl_handler);
>> +fail_free_fmt:
>>  	kfree(inst->fmt_src);
>>  	kfree(inst->fmt_dst);
>> -fail_m2m_ctx_release:
>>  	v4l2_m2m_ctx_release(inst->m2m_ctx);
>>  fail_m2m_release:
>>  	v4l2_m2m_release(inst->m2m_dev);
>>

