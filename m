Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596732;
	b=ZsFnQ/sjC/2+tPikdzs43QjpgfMkL45J9tbv4QnpUcxKDlOcxwbdddPmA9WXQKBlofrp
	 0HTLLOKuMoSLFNbjiQD3tdLPjkhssdRL0cdMU+Jv/7DAJJEIllFYHTaTks6YRF9yIMl0l
	 cW++dTr9/U+VeAeGrOMSYJ94HJPDWmpHkY7/YFGI0slQo+AiVlDMtDK7hWc0QXYcQ7YGR
	 fEVRPfFsGdfIYNQy0Oh+pI4+eKZwFbKlpVQT+24b4KbWuV8006zPrpv72azW4KL2kaIyc
	 Bxld106UVc1CebqFhyRncsXbpYNdAwFZxL72uBpZut3P48o5SfNXT4zKM9KO0KhBgdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
	b=Q0bBETkDz0Wwds/XBEVzjABmEHFLCWuuePzIn5UbmEB3VSdLeh0lJ1m1oifPC4dF+XTC
	 HPIY+IVz9WA3A2yBMnDXKOpnQ+6+Ms5TMkPcFQ+qrmbcYMf8mQ9u7+PbBOu4pvSJfs7wY
	 AQzK9Jvc7pOFuI06nIGrv6Ml7Iyfw29sRhnCF1lzRvYCC4oVQ/mb5DsNefFEBBw9yC7Ar
	 +mz9V8I3i7/3XYweziywEiG7p6Eql+WI34DwOqUpAg7CTr/O5odg/Bgzw58mdZU0PIUhY
	 2/01SFH329bBSR4OCdhTbMdFb2000A6oUNxXH13E2GOZEbJH8MMyx5d+mbqkk1XYm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fehL44XM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F400606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F400606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fehL44XM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfvq41523923
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=; b=GQ2GwTgllR/sXdJF
	OlP+ToTZFgziJiwSkJWCt5Lk2KRRVdSx3f9oUz5MtKOOPdiZj/HwZTKScvBGqrAt
	j+KtIkITScTKt4SCPGphl8SARO+L6zlhOZtetbc4sPa6g3ZsIf8lL0pykzo4cgat
	fvrK1q87dKomBNW7L2vZlLxoSdyFb9wCVX6H/duJIlg3ZqOoWFvf7+/FOgf44gcD
	runXyuf2f1Tk1XP/QLWwpl8YY2GgYhbByQcrhf5xi6uQJ43c/bNfb25Pkc2n6rTg
	hTqYrn4zTrewLd7aQYyqfRRaIjY+ZJHwg0PtvqwChwYzxScWjbD+q9tBa19QZHxy
	wso7LA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hum5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so124056485a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 04:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596730; x=1798201530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=fehL44XMmTny054693QrmVrF5SAjSVgKfhDfMrodc7BU/V1NjrxpsSoV4R+x6TC+0d
         0He1jgjZMnRN6QQpEyK6Swv63WUYw0aYz9lcvkt4pChKUvS+5jjfZYu+H7T1hZxLTSMH
         6e6Sn4aXs76FxSztKhwrABh5meeIb8zq5IurxxdmANav2vY8p/fBzemeVbHuY2BqsXvO
         E363aUQSTQaTuZYGTxyu02lNenmaW5tOivkSe5QKBqL9lJ6dwS79wsD1QeVqMOihEFde
         6eIgdRzMekjfGrJdWwb+x8o8m+UQhZtQCXcXSLDxid57MntqIzvhFe4omceJTVyDpkLq
         4UeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596730; x=1798201530;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=mllTu3Ne37/ENmyL0/NJPfAaKGdWn4fYKXICnc4CbUCpxJpT1hVPcUwdefQ2JNMD0T
         zDu/Yq6E7XDnhGmsZPk8QJnFsquaZYM7CU7B42lXHdImWG9OCnzj9lkzTFf5NDSeQH1O
         eraq6LiB6l2R1xb8w5ertfXnmxD91b36D2kYKdbg/o3zQLlqsFTy0Q2fcY3+7aXGgF1N
         i+yPMza163SZ52IPaY2MPSKNimikbaSteXJ/4vQWvmUfYBqRHUkOHy/HR+BdCD2tJNj3
         ohi55iRAUZPnJfaxyGbIr5CyHFnWrsSJ0TEZU9ZH3ttGMyTdDptfgeml6ctVebzR1AKd
         ZyhA==
X-Forwarded-Encrypted: i=1; AL+hErGxqaQR0q5j+3ZNVPrqVlF9tKHosyjxGIKpZHr0LSkojYuETIU0fGvehfwCzZdH/7nZSAVCLdK8KWB8Og==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2qQMbwDNA4/7pn/lz3ZeWbb4MLupvee8EgbwCan4rZmiiRSRC
	OE4/PAzTm5CCTMja284exDjeDzVaAsU44KUGxpsnQM18wOW4HoO8DNhpsKafua3mm6FE7lr7k9W
	KZrp4zWIBmqL4zx3hkyV9FnvHifcbnqO/tLpfLIJS1LMQmX3q1pbJF9/OOvGludKDng==
X-Gm-Gg: AZFdTZd59JIqAxBt9gb/emN/1LzT/LtZi8Cu0f+SBfcNMqPu8cN8oGPTZ/zifumJk9D
	HVx9y0+OtlvZt9CtWBvqhMQa7ZMo16FT3aCyBiLVc6rCCXRqm7NtUFVCNp205vNhNFYk/E5Tf9O
	KKGlkX4UexlUtR4HW5XUaTG3Oo4cmPt2fxZ/Xnb6c5kDOwt3GOfWYX2AJQdrsLVdounJotIUapr
	TZ5MpKwCAN633rjRvLJHVERGY5gLTmjdXqeGheBB0xAaZRbft+i5FBTGSK5vztd0d4caxhqqQ+E
	8xinI2jpDRCOlU2l6xRfHIEghmmbgjlZsUQg70tB035eZ/SHr5O8ewR3uXdedm1lb/bFjW+1bRM
	Eyjf5V5nP9LOzkdxDXe1xXkuNSCADIbNFV8mXHHLTEvuHBzt0nqzR5VD48txTe8PHYRFe5ppVr+
	0nRkTh8Mfq44bIFN8=
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225241885a.12.1797596730563;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225238685a.12.1797596730126;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm254910266b.36.2026.12.18.04.25.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:25:29 -0800 (PST)
Message-ID: <3c2db406-2910-4c65-9e7e-e75cca4d0ce7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:27 +0200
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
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
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
 <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b25263b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=_dxAuWobT3OqyNlPcWcA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: aq6TfGZi7-1FRlJaudZPUt-xtZDjlxJY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXw3FZl3QVxTMT
 Fx8xcHhB4ars8QpZtNVYK8Ji6qwjHcUgowtBQcCUfOuG6fv/phvCoAvZ8ziZJ6YyrsLaZO0kIqu
 hQbUDBKuxOOHEAiRm+EjWAgxYNyxdh0QpEtmDRWXuTrHoT0PzeSft2HkgfLIuGXDxuyoVDeA6VB
 0GiLHTrFv62YWlqcrDpRBu6KoIcFRU/9ji3kjpz/o2nutJEovX3o8v9r1si6do3I4qi9xI2imOA
 lnJ6g9qjgS/WPxEhhR9w0yxfrkQCz0g7g9efDTngidzvHuRRj+wuQpqE+WO5+D0w7rhkS1+dMMK
 zZXeU94neV2H3oMmGzNZfq7bbl6Nz6At8qPCmXorQ84ePbbkVWmzGj3kSaD88HIJYbqXxao0Ee7
 GwVsqLdykD7HsThBysBMuuRzpPRAJ4zI/vS/lPvHKammAY/X6Q1NNS2z/hqmvGOmRauVtnR363B
 n00e+gQgx6RgXxCMkxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXxPeCA1qujl9w
 5v0ej+cp9+YlMd+osZdJsKN94J1qJI4BoJnXeZVS9AsIVHq2IcqO+6HmjPyAedqHBxMxJBQ64zc
 NoZfsjrAwz1SVu18/Ui6vYDxVXeJ/74=
X-Proofpoint-GUID: aq6TfGZi7-1FRlJaudZPUt-xtZDjlxJY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 12/16/2026 1:48 PM, Konrad Dybcio wrote:
> On 12/4/26 8:53 AM, Atanas Filipov wrote:
>> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
>> settings and error interrupt sources. The port list, the rail levels
>> and the QoS values are taken from the downstream camera driver of this
>> SoC.
> 
> [...]
> 
> 
>> +#define SA8775P_RT0		0x6200
>> +#define SA8775P_RT1		0x6400
>> +#define SA8775P_RT2		0x6600
>> +#define SA8775P_NRT0		0x5c00
>> +#define SA8775P_NRT1		0x5e00
>> +#define SA8775P_NRT2		0x6000
> 
> I think it makes more sense to keep them sorted by address
> 
> Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.
> 
> Konrad

Agreed. v3 will sort them by address and use the hardware names.
I will do the same for the other SoCs.

Thanks,
Atanas
