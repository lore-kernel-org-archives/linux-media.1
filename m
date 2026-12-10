Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867434;
	b=rqxqGwgAH1FiFYGRLBT92vgcl7GfLctyp5AOfoikOgrmtdnsyEsiowrwQC99Z/Suiwn8
	 wi1kqtRDpzMwRe7nncxlhLGTLDOkcjxYX5tbhIQJUWniDfRLBTTi1eniubJKgp+NnzgyV
	 OCxBfSyj22++1dMtuY7YJkP0t95QOIL1hqYf+YV8i0Nrv4fuhW4uT7G2I0qVSGwDDfinn
	 XV7rCKGLlxV4cNIQfjBQq2OHX4mkqRzWBZioRX28JSs0mgF6TBomKQYusJ5zS1xKmmP5x
	 tYOcWAVWgku81TH7MKY21JG7euJpxGYSclHz6xEQS73aFFLRAbu7puyPbD0BycRv3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sOUOybCgv2LxwEtHafxPLKoWFIaCpZLIgbSgQ1Zida4=;
	b=YTB0bDEKc3ZDTp+5tjHOaH/y6+PuZEvb4GILVdc5wjecJFk07sPnEUZZmiL4W/hklj3Z
	 0hqEwB8ovj3TEU2QhcQDWpD799uMNf9IIWsmNIge2p68wMrxQvjGRjbrfowu8Mohk1g+w
	 ofIFt+o4JK4GGBKGPO6iztgzaGc1KOMlV2qXuaOvjZbYuilYSUTdoK7FGq/Ak/efZv/hW
	 jZupVNBgoJnNJqmh021pablcHn8PtZFHdrTHLZAR5ZRvCYELEk5cPthgIiYCdBQPKMaXf
	 iAIR+SLqIK4ixzuk+uZsDM98AaRzYZXG0uQ15cCA3mqTQihkOpl8m7gfMR6rbmSN76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bvlq8iqp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXbjw+5d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B545E606A33B
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 01:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B545E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bvlq8iqp;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXbjw+5d
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KtSRd1114400
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 01:50:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sOUOybCgv2LxwEtHafxPLKoWFIaCpZLIgbSgQ1Zida4=; b=Bvlq8iqp4y/Krwgv
	IDMT+6w1z4RqrWLi5HgIseLUFJv3W72Y7a4MaOgnAQYsEJnXCyylUXp8Tis4qqXg
	7u0HBJxPMxtn5GkAh06UaQG2ny/D+mlcq2U9npyhEsOxG16YsRmFRKgQuyNC/IaC
	qcg2xRDyLwWKeI1kzmUytDiidCRL1t/cm706cr2GRE1SPqq4ZcL1KNdDYfyjptCr
	0Fm081TCMTjW6EYYlmUG+bKZhjFAWq6b5eBftHOEZpqEt4WY6l3u/PhgLcDaMoHt
	vKo07uD+rY3AV7FKfVQRN0ZlxHj+mPaBQ2xY5zT+MRuIOcVJ/+mJl6yowky14GOb
	V67hUg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mran08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 01:50:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-313c7315becso316966eec.2
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 17:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796867432; x=1797472232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOUOybCgv2LxwEtHafxPLKoWFIaCpZLIgbSgQ1Zida4=;
        b=fXbjw+5d2B/yybWb4GkRM7IvbewwHjQssH1pYJH7olkdSHDTfuEfPMSyToqp25CiHL
         cQ6N4kQM0W1Am4NYpRnWR+f5b4KW2hF70KEtSg0IuF863leGsICg/X52DObdXS3ppKXp
         kNRptTEiZdtComsdF/M8suQkSp8ZbGEqD+k0WEqNWVUwSbGQscn6IdTbY154sEiSo2L7
         950YIkD9HRGd+Qvbq+/C98/I2Feg84+K0Dh5j30S+ELZL+zK8ILVptnoP1Zwdf+IhsyS
         I7Wt+ZEgm1zy5qEptrtbpxbV7+KTaqyc268DNHrNA7nVAfZqJf+AZuRFSu1Z98Bg+lpX
         nQUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867432; x=1797472232;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOUOybCgv2LxwEtHafxPLKoWFIaCpZLIgbSgQ1Zida4=;
        b=BcfQ0aPfqgWxqq6yFajmWaqdnznbLnD6T/DDplgPnZ2Aw1M2HJeP8zDtCxEoWnB6yB
         ons5EW6OUQwq4DIuLltd0Vdv67HvNxrUUwhhHgDRzqPXQgpfb8eEUFmkn36n6izyzbOB
         9mysIU/xp90J5kq3q2XcFi/v+xESOTttoesmiqxZD04UenLLA6Wk4IUleeFYwSE5U1IC
         a7CI/HuosuaaTXY3JlPaQpzEvWjHLfF6t8fQ/4xLRkbppD13TJX25k9zbka5uMe9/hOh
         vYqMNIaGcPYhM9+RNVwpNHQsG+FvI5y8VflBo+vCrUCFsd5ga/1w60UOGHdF+hB2+vTi
         Ipiw==
X-Forwarded-Encrypted: i=1; AL+hErHfyxJmZlKv1efuBJta48OPMj/DnFi66FHl5ezbR2pPvIKZYgrLCruj9DJVl2DpdDIDveGUbIvYG10Ftg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ97dGnW98+HO2FczttugSZpSNngEAofS6qbZPN7XzWDrQUpYm
	rYo7GlxmbJHDo0tRS6FH8bOYOdkP+aW5u2U63l+e9oaQoklG//MraC8pY/BFIRnKYQwlfT1iqiK
	flHeHIO41XyqhRqwDZxQKt1dCZ4TN6XObBOXi4pRuxHa857DSE9uWCbGEmzbvStCVOg==
X-Gm-Gg: AZFdTZc9Ei4GAWh3iLSgA5rvy7trt2gOFqyzA+DJI1X5+gnAjTGIYlh2Vf8LeiZYzuG
	KR0Jop1cUPbEolEn6br9USILsXgizQTrU2SR8SsyItmREVXPKvnxKjomZYYKX/UCO/sRsFSmjcT
	L3P7j2Q8qtHDmNzpzmTNTwdz0eJO4jVHpj//SZswkBWWh0HMgq0ifuMj/YWsa3YnR34ANVvfrH7
	lDWRfk+CUcancyzC54bJE6KA81R+ew0UkfLRtcEpd831w8YXUI7ZqJxroZjQfqHs/hTIhNzk0Zp
	YKsLOptJcletFJixDk2Lob33JV5YEvAzK50w5INw3PF1PzOWHRZ9L54QiouyW+j4WKQH/poyp34
	nk5YhfspWGeOP6QA54Yqkw6QFdLiY/PN4QLpr5NgjBKGCj1Y24GGzkdhn+iEEHmFdoGV5JFEw5n
	wcM6Yg6YcMTOcdDye+QK/XzqvtJmadXz7vhg==
X-Received: by 2002:a05:7300:f897:b0:386:a698:6755 with SMTP id 5a478bee46e88-389c33c166fmr4562824eec.0.1796867431931;
        Wed, 09 Dec 2026 17:50:31 -0800 (PST)
X-Received: by 2002:a05:7300:f897:b0:386:a698:6755 with SMTP id 5a478bee46e88-389c33c166fmr4562796eec.0.1796867431308;
        Wed, 09 Dec 2026 17:50:31 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm13398060eec.1.2026.12.09.17.50.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 17:50:31 -0800 (PST)
Message-ID: <2225b49c-6c4b-468e-9872-8b0becb846a0@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:50:28 -0800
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
Subject: Re: [PATCH v3 0/3] media: iris: Add support for mahua platform
To: Marco Ribeiro <marrbr@gmail.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261204000237.20645-1-marrbr@gmail.com>
 <275ec71e-7449-4e56-b1c1-a6b8e86ebccc@oss.qualcomm.com>
 <CABv75mLP1n9jQEQS0XUNXLcmEXyvrV48oP1egdP5aV+SYDEupQ@mail.gmail.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <CABv75mLP1n9jQEQS0XUNXLcmEXyvrV48oP1egdP5aV+SYDEupQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Bg4okKXBzeLAv7PhewK2yR4eTtp1rO-U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNyBTYWx0ZWRfXyn5nu0XmjyUU
 NmpJzBOiS79PLBKqWjr2PCCCfd3W3sw+l8qi2piKAhuYAe5iiXj5C3lifPHZZrhL4DTQ/DHNvLE
 1uDyIEIosVSQsN4FQ+ShVmGYMn6xdYw=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a0568 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=-nvQ4abf0tThYgf5Fs4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: Bg4okKXBzeLAv7PhewK2yR4eTtp1rO-U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNyBTYWx0ZWRfX6rLOenqTwVK6
 QJhf9PNIperb7UlSh8X1m8CZ5sT+jkdzAa0dN9QZn4L+QGRqyiw/ubR8PxMPfL7o7YqV9ShFcYD
 yS146kHdBrfgm+EqyPoYZajjx+lv1CQKmvIGbDvXJn2AiUmaTGP7cp5kOzQEEyijHZx6ezzAVpw
 sJrF2t6AQZnOOASWU6l7nJHQEdZ8xgzEV62p8Pkx6Wp+XHoIGNTCxkV1nUzsWPLaxxDkeJ9Y7e2
 9Ym3HS8bSIU/RD+0LobOXMWK2T6BynbJYOZIhDB6IMgADCZ7to8aFpg7zLYKYhNG9SbhTeyVGtu
 kPgn3B8gMUGxcRjl3sAIhfGv6MsDz6q+LJlcXx31HKcTEOVlQ3vaSZmqS4mEPnzG1wfMrUlNqpn
 6iSjsiYQ92xzc2CylKjlEILtDv4lHp8nNWJl5JbzJfQCbJ6COn9zB1yrV8pvRz9eKCql34TdzPm
 5JqD7EGdXJ0MIB23lNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100007


On 12/9/2026 8:45 AM, Marco Ribeiro wrote:
> On 12/7/2026 4:10 PM, Deepa Guthyappa Madivalara wrote:
> > Which version of Glymur patch was used here?
> > Any reason to choose an older version?
>
> v12 of the Glymur series (20261125-glymur-v12), with v7 of the context
> bank series and v3 of the unbind fixes, as backported into the
> distribution kernel I run (Omarchy, linux-omarchy 7.3.6). So the base
> is newer than v9.
>
> Today I repeated the test with no local driver changes: that kernel
> now carries your v3 patch 2/3 as posted (the v4 2/3 code is the same).
> Only the device tree changed, to enable the qcom,mahua-iris node (your
> 3/3 node, plus a video-firmware child with SID 0x19e2 for EL2). With
> Microsoft's production firmware the result is unchanged:
>
>   qcom-iris aa00000.video-codec: firmware version: 
> 14:video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d PROD
>   qcom-iris aa00000.video-codec: session error received 0x4000003: 
> fatal error
>
> for H.264, HEVC and VP9 alike.
>
> > I have used the vpu36_p4_s7.mbn available upstream.
>
> I think that is the difference. vpu36_p4_s7.mbn (vfw-3.6:rel0049) is
> a different build from the production image the laptop vendors ship
> (video-firmware.3.6-aeb98f00), and a retail laptop only accepts the
> production-signed one, so I can't load vpu36_p4_s7.mbn here (-22 from
> PAS init).
>
> Two questions that would settle it:
> 1. What does WRAPPER_EFUSE_MONITOR (0xb0008) read on your board? On
>    this laptop it reads 0x88000800, and the aeb98f00 firmware logged
>    "Configured core ... is not supported, Monitor=88000800" in my
>    first mail.

Its reading 0x08000000 on mine.

> 2. Could you try the aeb98f00 image on a Mahua part? If it rejects the
>    core there too, Mahua laptops will need an updated signed image
>    from the OEMs, and it would help to know whether one is planned.
>
Where can I find this fw image (video-firmware.3.6-aeb98f00) ?

> I can test anything on this machine.
>
> Thanks,
> Marco
>
> (Investigated with help from Claude; the
> measurements and log lines are from my machine.)
>
> Em seg., 7 de dez. de 2026 às 21:10, Deepa Guthyappa Madivalara 
> <deepa.madivalara@oss.qualcomm.com> escreveu:
>
>
>     On 12/3/2026 4:02 PM, Marco Ribeiro wrote:
>     > Hi Deepa,
>     >
>     > I tried this series on a retail Mahua laptop, a Microsoft
>     Surface Laptop
>     > 8 13.8" (Linux at EL2). The single-core power-up works, but decoding
>     > fails with the production firmware the OEMs ship, so I wanted to
>     report
>     > it before the series lands.
>     >
>     > Setup: patches 2/3 and 3/3 backported onto 7.3.6 with the Glymur
>     Iris
>     > series. The node is qcom,mahua-iris with your clocks, resets, power
>     > domains and OPPs, plus a video-firmware child (SID 0x19e2) for EL2.
>
>     Which version of Glymur patch was used here?
>     Any reason to choose an older version?
>
>     > Firmware: Microsoft's signed qcvss8480.mbn from the Surface Laptop 8
>     > driver pack:
>     >
>     QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
>     > The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and Surface Pro
>     12 packs
>     > carry the same build. It is the only production-signed build I could
>     > find.
>     >
>     > Result: the firmware boots and lists formats, but every decode
>     session
>     > (H.264, HEVC, VP9) fails at stream-on:
>     >
>     >    qcom-iris aa00000.video-codec: session error received
>     0x4000003: fatal error
>     >
>     > In an earlier run with the same firmware, a host forced to one core
>     > (vcodec0 only, HFI_PROP_CORE_ID = 1, as this series does), and
>     > HFI_PROP_DEBUG_LOG_LEVEL set, the firmware logged:
>     >
>     >    vDec_SetProperty_c2(2421): Configured core 1 is not
>     supported, Monitor=88000800.
>     >    vDec_Start(2951): Configured core 0 is not supported,
>     Monitor=88000800.
>     >
>     > WRAPPER_EFUSE_MONITOR (0xb0008) reads 0x88000800 on this part, and
>     > WRAPPER_CORE_POWER_STATUS (0xb0080) reads 0x2 with only mvs0
>     powered.
>     > With HFI_PROP_CORE_ID = 2 the firmware accepts one ETB/FTB and then
>     > stops responding. Microsoft's Windows driver ships a separate Mahua
>     > description (qcdxkmbase8480_ma.bin) with HwCoreId = 1 only. My
>     > unverified reading is that the Codec2 path compares (monitor >>
>     27) & 3
>     > against the core mask with the two bits swapped. The DirectX
>     path Windows
>     > uses doesn't run that check, which would explain why Windows decodes
>     > fine.
>     >
>     > The vpu36_p4_s7.mbn in linux-firmware (vfw-3.6:rel0049) is
>     test-signed,
>     > so this laptop refuses it (-22 from PAS init) and I can't
>     compare it.
>     >
>     > Questions:
>     > 1. Which firmware build and EFUSE_MONITOR value did you test with?
>
>     I have used the vpu36_p4_s7.mbn available upstream. As EFUSE_MONITOR,
>     is read only, I have not modified anything from driver side for this.
>
>     > 2. Is the core check fixed in a newer production build, and is
>     one going
>     >     to OEMs?
>
>     Patch 2 of the series already includes the fix for choosing the
>     right core.
>     The session error is resolved with it.
>     I have verified the build on Mahua platform with a yocto build.
>     I had Glymur V9 as my base for first post and above for latest ones.
>
>     > I can test a firmware build or driver changes on this machine.
>
>     Can you move to v9 or later for glymur patchset?
>
>     > Thanks,
>     > Marco
>     > (Investigated with help from Claude, an AI coding assistant; the
>     > measurements and log lines are from my machine.)
>
