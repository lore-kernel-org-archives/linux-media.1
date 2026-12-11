Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008982;
	b=Bsbt5nxKE7M8+vHpOJZcyycxaQmJoMxeY2w+NwtMdeM3Zv3qAldFkjBCXYSP25S6f+Qm
	 6JqH89xBnvwiCQ+a2kdvgMNUKjSZQJEiqmqgIb/VncooG5bgxbG8XHafIlD8NFtBG53DD
	 m1dWZR5hVs9J4O3kmsm8mXFXbg+GiIdPEQzcsSJKJ+irY1Yp1VfAeQWX18Ww/W+lJywDX
	 F34pTDsQySxoAsDPJ+Yr40wS/yPT7uS9lQy+s+9TN0sGP393jNCHEiWVqQyMN6aCwHfOQ
	 zuNZrtl5YsE+wdpWdj8MV8Bgop6pPhUK1waJGa5R1vzMlmy8bYwPxky6Qt++VCWyfTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=;
	b=zPBeJP1RcRQZiC2QeOvQscld5YOBrKsWMNFtKyAVH0d01UO3pxAqs+x/d/MsjHP1pbL5
	 n1waoymaE7iMXbqbXCCsGxDjIfrxo1HuEsaUFkKF844jGu5bmv90AvrcQ3Cz7hKBB6TKV
	 4FDXypB+TP40HC/KibPq0hsirGuRRX89UV/Mbn+xb9TvSVsXba3dAm45EaMZvrqdhw06K
	 fihbjM+TFYCEK0ijR5Fq2ht4IY951evTMjMcca8mUrg4SJDxagfg1cNjcqdirrkZAXyO7
	 28ttX8Pugv2odLisAS8wBOjyoPI6einx7KGLrlKpU5JP6lQW0QGhIA5gE1AA4Fz6fwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIs6kiOH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfIDSfu2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC47C606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 17:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC47C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIs6kiOH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfIDSfu2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuTuq418225
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 17:09:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=; b=oIs6kiOH1oPOBW7n
	iW4iUv7bpH9aJbX+wR9cArpHnzGHIijBMrOUgL1fCAS7X7jtHw1QUArQfmhP7QWi
	y0VzQp8USN4ZnX+T0//2eY6J8NfZypcYoPARdHLijqPEdGTby+uEcxAd/LU754IB
	7iT8nFPAmVncOdCWLESUsCS8buMEde0xBBsO65ra29ZZEmgk3/FwWHr5mQsPLn3s
	0UL8EwS1I8I7aliFUaGSc+5Du+CemTHmL7arOEMyNsX/NnljSn2eITaJOQdCtZZy
	FTiUbu84iHMEO1IWrzhgz6PM2t4MsE0GNSipLL+6A4mOpxowPgts5pIOZgfbw8Gp
	N3iPHA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdcckv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 17:09:40 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c82cf2652dso370903e0c.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 09:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008980; x=1797613780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=;
        b=HfIDSfu2xfsCFSOFEWPD/iGyRCGAlcVA40XHAGBwbfu781PJUeRUqfU+ftuGoCuoe1
         doJwoExLLsShz/nSqXOTCgH61xAlzh9d5D6tzZwtWgI3poL9GHjAhtzvwur/VeV9rOvc
         xYzOCxhTpX7J274gW62dMHBVm4cE5emrRegyC9ZrFWsISJmOb67vmcsB3hVA6Y2cOxA9
         HNeGRU0IYqItKhK3lhWGoVe91QkV5HPsehu2zS6mQ4fl0FCEFwTOZ3Kg5BNktQ0P9VL/
         8LvKF4iuOSHkvNuB95lIltGd+a5yoGNloeZHLs9276VWaoqLHZTcEIN42ocWvckhAgYx
         d9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008980; x=1797613780;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=;
        b=VP2OcCilYSEpNmrL2R2qsxm4EdCbsYpZUShbCX9KzDonqg37T9fOjbCscZ+84VILgf
         EmSoY0DP12PEP0rcFAG9dMyZot7m6jOL1DmdEqyijiED+02QuegdsF7Ge3qPF2iozmGJ
         BeyBHmKO+hGnhRirS9CrUsmuc+mU51DHQrOaOfd2Cx4opWuzneJNmsqWpEOVsdt0DNsE
         DSpLm4ezMbwlMPO7xj/YT1fCCV9WEfFV+APQhIcmd8kAgaanH+yDXm8TyZ5WbSz5bKJE
         FMzBM3WJdSp+n481edPK394xryEx66ujdJhvoaji8DC8DAIHD1Rf5vYVETXbLVQpkv8q
         chuQ==
X-Forwarded-Encrypted: i=1; AL+hErFFF6J+GcmaFerC6tdOSjo2yVfBXoU4GTc6Phe90dwPm46o/A2XA0jz2fpAYnJpGjOxuJWlasRMp9exXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAfkoQ6S6STEneQ9P+i3uaSFV3ZvkfEVWDArnjZbvTOMgwZeKT
	0mkCg8cANGtdNfUuyhsBl62QnYJD90ofSuybyYI5hYcBk6xvnMTC4aEhgXz3eZS+ng5BpR4Gx0X
	ac8cNUANpOwEVNmG4Dk8WkrY1D9hnXYIy9QAkj7IUZFv6eRfwBhnaWOvGMwhyZeTSQA==
X-Gm-Gg: AZFdTZejGSCLPUl2hLM/cUo3QMmr+WOE+ruxqddvKh5pe/e8NeY7LksYlARiNR0MPdd
	cdLIbGLWilbI7OAPigFPChVlL0/m4HBYexFXiIhZcjCJOPbGNmg1e1f9RaTQ7RuDOeSqY58L8a/
	OLf+t2f0XmGHAcEp1NDmd0JdGsLo8mqJY51Hli6sJww4N0oZv2TXETBVBsYuH2Hn0tnIgrzfeZQ
	Zpj0N9slMd8Oe9BlGX74qc87SQTdoDdrjyr9/lfPkja1+ms3/8qHO0sAJ8SJgeSqzLJAmFQ2wcE
	HHZnbAt2e9IAU8kOQPy1CegwOKFvyADbvZTz9N9t6s2vLU4UADvVwCLpLZ3qTsUTlwHe8M942Bs
	VxfeyZk6QGd1mB3iQ8GlAbVFFFhK2ldrKGLpB5hSpaymqVGtsonbYy6BbYwvM1QijTNkFkh8jrJ
	mHqaRw
X-Received: by 2002:a05:6122:e184:b0:5f0:d45:476 with SMTP id 71dfb90a1353d-5f0674899f4mr2800003e0c.1.1797008979735;
        Fri, 11 Dec 2026 09:09:39 -0800 (PST)
X-Received: by 2002:a05:6122:e184:b0:5f0:d45:476 with SMTP id 71dfb90a1353d-5f0674899f4mr2799918e0c.1.1797008979193;
        Fri, 11 Dec 2026 09:09:39 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab10a8sm100604466b.63.2026.12.11.09.09.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:09:38 -0800 (PST)
Message-ID: <c10be2e5-d2f3-4beb-a0c0-ae27261fa5f5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:09:36 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Georgi Djakov <djakov@kernel.org>, bod@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 6kOdn2zJ6PZXeAwc4elCq7MxaK44Ce7z
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c2e54 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=9kV24CoqPET-6cmp8SkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: 6kOdn2zJ6PZXeAwc4elCq7MxaK44Ce7z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX6BeUHJz6YuM0
 5rWyUX1K8NmgyliSM/q4witLYjOV0T5rs7g4f7lbyk7cwILiwEtOueS91T3lHbk6Xgqv8PNekDy
 u0U1vQlKJnSxRup/SjFGRpnYCbEyEqufZUUCj+htmpVG/j/G/uibq5rscWroqai9PyzCMmTbIln
 0NFuLt1ipUrQh27wXv9o4GMNd7L6lydI0JJ3Z4eMBhQcqDK0I/BWoroImHIy1+FcPQMjm3Dvcbo
 knYVPYeWf8YHm0BSnHjrH5qXmE/5fciO4v5krwSjVRYAbZTXxMBhEIuOKVDTCTF4rX2DeK16C+M
 1KQ7zaoZovbfh8cc4F+9anuE1TUUlNbCR98tldVP7fqk06IRKvvZc8NeWCfAi29PEr1v2ERJmZp
 oph6ZlG2ZUaPBkkEjlLqHqrnpiC5l6My1P7wE/U/a337hNB2CkwZN7EOb0KOIr1JU5DjCu8Oq1A
 IycHaQUcbFSchk+TH8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfXzroi9qlXWcqD
 Nja0etIWmTpcR4t/rrzjhGQX589/+sKQzATiMBOO410AUXeq/cEJkoIV5BpfC25ByMJJjAb3N09
 v6Ukgv8QhurF5EzlPfx0+DwxxEwjHRo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110068

On 12/11/2026 11:12 AM, Georgi Djakov wrote:
> On 12/10/26 3:33 PM, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> [..]
>>>> +
>>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, 
>>>> u64 rate)
>>>> +{
>>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>>> +    struct dev_pm_opp *opp;
>>>> +    int ret;
>>>> +
>>>> +    if (!rate) {
>>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>>> +    }
>>>> +
>>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        return PTR_ERR(opp);
>>>> +
>>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>>> +    dev_pm_opp_put(opp);
>>>> +
>>>> +    return ret;
>>>> +}
>>>
>>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>>
>>
>> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
>> as the client, lockdep reports this chain:
>> icc_bw_lock -> prepare_lock (clock calls in set()),
>> prepare_lock -> fs_reclaim (clock registration),
>> fs_reclaim -> icc_bw_lock (icc_init()).
> 
> Right, this is what i am expecting. And there is also an OPP call that 
> makes it
> wider than just the clock lock. The dev_pm_opp_set_opp() under 
> icc_bw_lock also
> takes the OPP table and genpd locks for the rail performance state etc.
> 
> Probably the best would be a commit step in the core, outside the 
> icc_bw_lock,
> if all this can't be handled in the OPP layer. But actually can it?
> 
> Thanks,
> Georgi
> 

I do not think the OPP layer can handle it. The cycle needs only
prepare_lock, and clk_set_rate() takes it. This is in the clock core,
not in the OPP core. Also, the camera NoC AHB clock is set without OPP.

>> In v3 set() will only store the target rates and queue a work on a
>> kthread worker with SCHED_FIFO. The worker will set the clock rates
>> and the OPP outside of icc_bw_lock.
>>
> 

After this discussion I drop the worker. With the worker,
icc_set_bw() returns before the clock rate is set. A client can start
streaming while the camera NoC clock is still low, and an error does
not reach the client.

I will look for a commit step in the ICC core, outside icc_bw_lock,
with minimal risk: an optional callback, so providers that do not use
it see no change. icc-clk could use it too.

Thanks,
Atanas
