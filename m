Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202943;
	b=q+G71ZkVR0/wY57jDIQ0uoUxp8++eeLjVV1GyefgCYFKz2tbISZM6TsuSNJ2YSoszCUN
	 iZkQyP1Ap5SZxmplcquk4qzvJmObtDWAXB55wE/3heSAIqJhI78Vsi+nmSSt0VR6Kr8+y
	 ezP1wTeZ0PKB5ZiZNwSI/j5Gyc81bN8UxVQRswuCT+NifVJm9W+ES2nKz3dNPKTN95BN4
	 gZvlea99V1LYQV9bOztgru9RyxlCOqtggFlAJDRzLbejSvwuY+tNeb3tyv0kV57TmkkWy
	 DcVksZEh2c+58Ui2fmTEphmwS567kzVBUkF2IPk7o/KujipzLHcBrP+Zc9K66mnd6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ng+nzXBeH6ldyeUv9eLY2b8On2lAB9JJuhsszp45xQg=;
	b=3r0vxmWA5Gy3M+iEvKFO7TpxHH5/+gwGF0FB2lj7ZaqYse9C695vqATw2lRoqe9iat3D
	 l9Tc4al9jCmcWUCQPyMV8HTbepqlNXFVMNDhwA1ID7D1f3mMXv/+Kh6GFggNiNyAbfcGd
	 6tj+475/CiF8zevx+uHi8Io3EPj9c8jdEUp9UFn18bIFLicZ1chIPakobMIhsoUKGjWLF
	 jXOz1tnv8azZDHS8XDVmRpgNlMaZqavbjcWgbd1HNq80Ccdm03Q3WhO5eG3Fx9q2LclpC
	 +x/2qmq1/H8sT/tBxAkCkrVkKuFD+zrkBGS0xKbCHPq6oEEydgYPK8j295YYeiEJqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yxza0gN6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b74za2IY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B164C606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B164C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yxza0gN6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b74za2IY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p65E2382949
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 09:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ng+nzXBeH6ldyeUv9eLY2b8On2lAB9JJuhsszp45xQg=; b=Yxza0gN6gdjdIirb
	AQaG1L7aouZDeruvmbCcXp1gj5hD9FZRMOhvXaVAofmWwHZfRb0QvaqFpZDJf850
	2t/H+cCnxpaH0QSalTcd3zs+tc4rFnLjEwSmbKwG5lSAIQJ9fLy62AuWJ0WAUm/q
	ics6pdGKXEB2Ax6syqffYTAfQJMz4x4Nu6j3pQ0Huiune6itU9QvCQtXLSWBEWyX
	kAlf7e2fIO1oryIjF2z5I4OKml3nrqTVt30hWDZF/xAf4+YXlskZ+YUzNwsUL/w0
	a/BVESIdJZa+N85OK9b5tdbPNs3tz/prutJY9a+E5x3mZnjfIW4iAP8/ZiL3RZV0
	6JD+mQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jhcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 09:15:41 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so6739857c88.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202941; x=1796807741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ng+nzXBeH6ldyeUv9eLY2b8On2lAB9JJuhsszp45xQg=;
        b=b74za2IYzTR70aKDdrGEpChu73JixRiwjMe/RrNAT+K383R5cRUcbqcZt0Q0UMc1rc
         Go0ukwdDctIPCXIOjS2fYs4jPkdqmeqQEPAQ8n48DOZc9QNVP78GbmiQXMN2pId3iljf
         E2IcCuLuMZmhfN1nsyEi6gshdl8/4V/Zm3GXAirCD67LTHxDJTpHwiFd3ZBisxuQKDGZ
         XHmb3PPPMYH3Vx0qxyeNMPGLYA67Zw3dmwphKuS8uZpfDFXhBwL37mD2lWCM9miSoCU5
         HhInSMM0zVVG0My8UL8pI1hiC55XCe3B3YvANau4wJgh32mUcFP6Q/Z+fPL9K+cEOrzT
         6R0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202941; x=1796807741;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng+nzXBeH6ldyeUv9eLY2b8On2lAB9JJuhsszp45xQg=;
        b=XPUHg2Eq4WcK0glctHqV+tMwgOPYBu+1dS1P9f0Z/3qWMrdIInW75RUWeAkdHuwIbd
         3KA15KMIhnY6dFuSYZ0UtJlD7zNrb21qP1ZIbu3RANoZBfwg4boZotOX41vmMjdTVSwD
         JEC9oMAr3Mt7RE0wsUQAATRq66ZlEDMePkjXPUVF1I+fDVlMt5kEvtaLbOAgvm25KsOK
         cTyVrWVhVgbOt19eLhjfkG2JcdlbtNgVPqld2n+ofHQK85VN/jSZrSgOuFq6vj1VBNYH
         Wc9BmbCfwQwi3DXJbg6d2kRQQdaPImvY+JkyEU8aI0lp53NmL7ckol75cecVHATiH+3C
         TuoA==
X-Forwarded-Encrypted: i=1; AL+hErF07EYarh2xiADT1Kr94vdirHiKGW/YmSBqyRHU43QLsgynaDfX3dZwgHOryKd6aCULOaqcsNy9E2weLA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xcAV6A+h/ZhJdRDO4dTXSPtx/Ysp0eWRcps1M1FJCJFLHgQgz
	NESFjnH/yBhfr62sPEofK68+9idUiGLZLbeNPpS911nSUK6KHpJJFqNi2NngqOn5u/GN89O1Kuy
	Bw57hcbH+C/aOfCwh6w7CFnBM2vf3qkol03dIk9zh2BTIhxu6fcCfYf24Jb13KsJsfg==
X-Gm-Gg: AZFdTZdYxb7BxoEAcnvJS14KjRyALXRCrNkGhOtb0NHh/R8B1RWpae8ICzR2cNdpO/S
	4mJk6E84JyZx33vyYx5/qPWhm/HGGOBL0wvsLNDbUw5hQ0t7N5buwTf07/MpLBPzc8BCEevJ+ep
	uzo4RBryXDc71FSEHUTLgod7aANFhyeYMxb68/lN6jC4mLjJNMGhhcSuCOv3wLieT1di0ZCKgON
	Sc5acU0x6zLARvC1RHJTeymZnJYRpyD7dhVRfDUeDEbMUrWfnhCjvbOG0sYURcnuW7dDYLwHEfo
	NcFvPrTJdt0u9JLIwuI3dV9hWPwnUZIzbbJ/PxxNPcFCj1d/DhXcIZvc0nuIG5JyQlSPWQXZqJ8
	p4YHuWbVEJaIeKWX9IYrod1cjSYBVWgG7DcbcNIkJ1K/FWyjTBaFMC6oKyrsV90R5RwoBEfjOA2
	SMhHc=
X-Received: by 2002:a05:7022:3c07:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b556922d5emr33179981c88.39.1796202940909;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
X-Received: by 2002:a05:7022:3c07:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b556922d5emr33179954c88.39.1796202940262;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
Received: from [10.204.100.41] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm144504527c88.14.2026.12.02.01.15.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:15:39 -0800 (PST)
Message-ID: <d3e60555-53db-a76f-8b3c-e2e3d585d7dd@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:45:32 +0530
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
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: Re: [PATCH v3 2/4] media: iris: Disable the system error work on
 removal
To: bod@kernel.org
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261119-iris-handle-unbind-v3-0-52d467a13907@oss.qualcomm.com>
 <20261119-iris-handle-unbind-v3-2-52d467a13907@oss.qualcomm.com>
 <179604311084.1329975.2425990508110024419.b4-reply@b4>
Content-Language: en-US
In-Reply-To: <179604311084.1329975.2425990508110024419.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fe1bd cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=K7EYZ_02sBeUhtAYeKQA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX3si3RDkXdDA7
 jDN9A5M/wLOfaTALiEhji/kubG5e9zXSu7HfRzVS/NC5GdMK/92mjQjZD/RqYAsdH6dV/9Ez8Yp
 QeDb29FN6yHKBsONpm70z7ni8eYubCo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX7ulLSGs9Bl4U
 sMLefXlh3fyjYeRSG745BRS8/PyP+yEhqo1SE1YXFo3AgRLQIAh9jZ6EQ+SlG/aozbaNFl4sQbB
 0WBUkLL+rEjuTwkOGtPJRNWIsXQ7iq4ja0nU8f9z7Vg2yjgchKMVsHKflSGkIJKzQd2FPAhRx+E
 2qW9IuVug7nZj+UKgjHKscBO7+mYKAluiZGwEWkAYvmp7/s01dQ6VmZ2GfTB6gveWsX6/xKnh/h
 67/ThzDBmhafhibrQ9wRrpilnxCorhKWjg0abydyLXcaIokfNlHzPXHd2Jia58lS2O1nzrJ6TI1
 kJB3Gc860q1KSlcxO0LEw42KpQ/eqzlHg10Wl5goW0DFm/a5CLC731vHgaJxUdqCPaeILxs4Vc1
 jhJl6mW8CfM74EBHZqhflhXoCb2kRBLMS6U1C8C+4IiRxKeW/TuhFQLNUAgDBkw146potHw/nZc
 JLwY7j/RZ0mQn64S9XA==
X-Proofpoint-ORIG-GUID: rdjY2bgCL7_lnxyGF9lzEFqQfXhKlbon
X-Proofpoint-GUID: rdjY2bgCL7_lnxyGF9lzEFqQfXhKlbon
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020036


On 11/30/2026 6:21 PM, bod@kernel.org wrote:
> On 2026-11-19 17:15 +0530, Vishnu Reddy wrote:
>> iris_remove() calls cancel_delayed_work_sync() to stop the system error
>> work. This cancels a pending work and waits for a running one. It does
>> not stop the work from being queued again afterwards.
>>
>> A system error interrupt can still arrive after that call. The
>> interrupt handler queues the work again. The work then runs after the
>> removal and uses resources that are already freed.
>>
>> Use disable_delayed_work_sync() instead. Once it returns no new work
>> can be queued. The work cannot run again during or after the removal.
>>
>> Fixes: 452480931648 ("media: iris: cancel sys error work on driver removal")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
>> ---
>>  drivers/media/platform/qcom/iris/iris_probe.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
>> index 343e44c6b9c4..6f02bb629867 100644
>> --- a/drivers/media/platform/qcom/iris/iris_probe.c
>> +++ b/drivers/media/platform/qcom/iris/iris_probe.c
>> @@ -251,7 +251,7 @@ static void iris_remove(struct platform_device *pdev)
>>  	if (!core)
>>  		return;
>>
> Wouldn't it make sense to devm_free_irq() here before disabling the
> work-queue so the interrupt handler can't run for the rest of this routine
> ?

Calling devm_free_irq() here can leave the IRQ enabled with no handler. A
sys error work queued by the handler before the free still runs, and its
iris_core_init() -> iris_vpu_power_on() calls enable_irq() on the freed
line.

> ---
> bod
>
>
