Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688624;
	b=Oi/x6WziLA7zaBNAZkMSOzktcPAtH3pfxtqUwSKgYtFzzeqUyBy/SQYU9WDZx+0d7K4Y
	 f+nvsaqikIRcMCzFHZ2ZNcaiCeHrB6DofU4QKcbYucMGSKcod5//EckhGYQlB9FSsLfRz
	 IYOT6zPzGbneemy5TGeT54Do+zKV7+YnC3kordN25gGHE3WMOjwAffOjT/KuSi/5gJprS
	 LehzQZ6jTeAJBbAtAPQQ9/dqJ879/1gkcdTQhZLS1jKrI2WeEb8lkQhuT2pp6UkJDBX5M
	 o5lXs4IOJ9F1+IqrEhBe/gQApzQwMwPbdlb1qgGiXcLDoS7XplKX3751utvGKv6PnHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=;
	b=K40eBnB73YCDt31CTGkbsmoYoB/fBzGa4Fqj7vwgVxembqwrnckVpeMOlgNMq9oGKCi+
	 Re81wPUf2mCUXcIoGuQzV0xZ6J8XkLsl0cTebnE4ZY15S9F5rMiptUAghprKKjDnkdK0U
	 X+DPWD3zlEpH5Z4Rcp9/Mb0EerHFI2burLWzqFKz3+Z5Qu3wn1sOpsKIgA3JdmmWlHG/8
	 CLh8B/5oejVFz8VKvVh0+uJyq1vJV7SXXbioqRqQ6a7vcUpe507fmnHIwtSsG0ww5snEI
	 CU69TZsVojWtYqWBDathyZumztlE0M/erMxiN/mSLnzgpdPCoJcdAQqk1sQgeI2XtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4L+y9UB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwTsuslq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2735C606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 00:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2735C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4L+y9UB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwTsuslq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQB3864284
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 00:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=; b=L4L+y9UBQQpFOSv8
	Q/UI80upWvccMK/DrKAIfkVYz7xwuZVB3ChaAvkSkX7LHWkMvUZP2pmGyOVdmPGD
	+oFlLV4oriiiJZQ+uAc/Ciob53D0Kx+Rr6cvUOr5eA5UFtDNUFipPg+2Adxfdy3x
	HEacvGY3T45/6B8g3Y1G7RcvZKx7hGpxrPNgQ7MO4FPPx66h5a7MFFj9kdmhEIyA
	8gDzfRE980e0fhhX0NZHd+PJqF5WodmdzTBjxfr40r/hbWSRQloZiWK7y75O0tHO
	g4UjnLd9be1hrDq9mc+5mJADu40YRLuDhfp6CjqjZKzNNWFXS5+lvF5tCZwEqrRB
	bhFW9Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0eard2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 00:10:23 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3875074b532so328202eec.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 16:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796688623; x=1797293423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=;
        b=LwTsuslqq8RRYTywVBi7yPIZNYJT9utEtcGkLcOydQnJ0L7zKPTZzBB6VR9iF/WZct
         QxgcNzAwDeHo4IXdjD5UAbAg78pouRt8jZG68K1DRd5A7iD6L+smY+pTVevWIK4pSYdC
         faEdzyccwpLktxSlpBi9q73h3N6DagzeDrtP0i5EXKNY9YuRYFpH6WMDYVwiiYkTyiv5
         7Q30nR6GWT4jEv0UQNeBVwz2JdEacx9kvVyMn9Eb6jDLUPO1skRWon1TsalNsN8oX3KD
         gyYHLZ2gO0hPcUo5OnV7hF58vUJBw9WgrSoWwziLr/Det5AzK7utd9/pTJxVak4ePx6k
         SPcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688623; x=1797293423;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4iK+0rZjH+ImXyMYR0RCYnVZWBddVdDWp2woUUunFk=;
        b=a7lP3jn0b2Osz+PXUh4s/GICdTCuS/qVtElslDJ6xG+rrtHfbCGGBnILxmNuzp4HYa
         YGYvUpfHL9Xrnk4pjYnJyytKY/l6wSQsLK4aZkRN0kBdeYOw4Ax0HgSuMgVDgsxz0xds
         69zcDrf4QvuOe2KZo0WObHr7kqtW+zsTf8JOHQx3tcf2zSYHpexkJWBAE3dkcw/ETr7F
         zSPe/BPYHPmgTDvZTr3YQkhMKeINPH8LZNZ+2ZNsWnt6XxtYVm6dUwmT/ZnAjcr1aNK5
         9y+ZlByGoOpbKNYjm5BcBr83/PHUNy2SU5lEmNtAm+aOkB/xqgdcrkweCv8EtkA2xK8N
         0Cuw==
X-Forwarded-Encrypted: i=1; AL+hErGCU6dF4/YaP3KqUgXENIrqSIu2E3eRbjLlcoC6ixxWk4ioKE+C7UWs1or71/bIfsF8B/V0BXco+vSLUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0J0h3zpD9eXOHILN9ZLN/zNopzrAOXBGwwU7K2takVJ4WZRdA
	yU5mEavGMy1yftOvNEmLblSEnRQ1GpB3PHxyLplBImxtu6YmbDY7CUvzX07U9QWW0K8KflBRoQW
	zrXTFcm+3Ohix4AEE4+MHntc2f8WEIf2ctaf1t9a1wEm5cT6eoWpkN0hRwKeu8rqolw==
X-Gm-Gg: AZFdTZcfTzbOQPBaGxY7sonh/pf/hGrnkP0RwhEBitYgqTgirvWGovwwiIucyRWnjOC
	RkE3hgS2FY1hCxsUhodboRgrTkeJeEw1HimIh99K5OJgJm28QWvF+39hMh4tioOjq6fZMYvms9R
	8rxdlL59uNbvLyUxvGDAlrpR6k4tX2RgZYHn2M8oPmx+ZZMz28be0hQylxxVDxVTwUgDmhWDBoy
	pgzhATNCniWcjiPTM2GZSZeTRRblWJGZxuXzC+k1oxbPpf17MfEi3skYPrj83fkW3pLannYhf1l
	W5jRPrwpwBD3tnyJTHHj814qG8cN1qvsUw/kKz7ieXBboMPI7N8hxwXmUQwww4ftA/v+yJ7Dpsa
	0sXc1HgkBfzQP+UFMQiC5hkY2+ud9rTKLhNz8hOVGDEMvsdaecCN41PtFwcwT4tx8LzVzpvuHlH
	uEJk1XX9oGIfMfPpGe1fLvwudAUgjN0BoDCg==
X-Received: by 2002:a05:7022:b147:10b0:1b5:b37f:4934 with SMTP id a92af1059eb24-1b5ddeda317mr14265573c88.0.1796688622251;
        Mon, 07 Dec 2026 16:10:22 -0800 (PST)
X-Received: by 2002:a05:7022:b147:10b0:1b5:b37f:4934 with SMTP id a92af1059eb24-1b5ddeda317mr14265539c88.0.1796688621704;
        Mon, 07 Dec 2026 16:10:21 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm37282087c88.15.2026.12.07.16.10.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:10:21 -0800 (PST)
Message-ID: <275ec71e-7449-4e56-b1c1-a6b8e86ebccc@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:10:19 -0800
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
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261204000237.20645-1-marrbr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LBZ9cSysma5XCdmXLud1OnLSUHYPuUFr
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b174aef cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=DGOCiVz8N2cEU1N_BYAA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMCBTYWx0ZWRfXxL8XdB7dUxYw
 mEUhGpWseMuo+8RFFFRmygTXPoMJUuE0zWi5tdtEvg4gEeDQfchuPJbU93mY7ODf4s0iPcz70Er
 blx5IKaSTNwwxz9EVw8nwTYJNM1627VhIZ0Cq2VnJJnDRH6b2q+HGPIP/VBsw0LbzAi1N1JPdnJ
 BqlJVwhwD4q/pRn6Rjuw1ru7hWSn/gmwfx2l0Ro9G2JDIKdDerT+kSpKMoC8Oxu/o3NgmoFC+eN
 3VG5Prk4eCE0cKvHIbrr4pdU9q1TyU/TS9XUmewLKngTTtgCiuixDW7JKo2lnPfScC4x2GSmCsJ
 EiWGIa/ZCdCOW8fsaJkvZkK4xWI2i4YOEMX/pjXfyqlUW9wkMvp8eZn3qjovzmDTvbAFDxSxF5O
 n1LAYPeivPV2vI9F2CV3hCNMo/CgdMzRBqRIb0pUXkdvpUmlb/Z5vMX59M8jvrStAy/ggIZlFZ6
 kidCpx3ahq84QR426rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMCBTYWx0ZWRfX+nhETi23p3MX
 ZZfKOduWcsS05NGbi8oiFaVT9Dezg9WwBX+xV9pXn7rfA/QbNeMTXMFZ57SoYmyZoxATXS3fTi3
 iWb4Y/7WOye1uXGRumyr4AdXlaq/CJ0=
X-Proofpoint-GUID: LBZ9cSysma5XCdmXLud1OnLSUHYPuUFr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080000


On 12/3/2026 4:02 PM, Marco Ribeiro wrote:
> Hi Deepa,
>
> I tried this series on a retail Mahua laptop, a Microsoft Surface Laptop
> 8 13.8" (Linux at EL2). The single-core power-up works, but decoding
> fails with the production firmware the OEMs ship, so I wanted to report
> it before the series lands.
>
> Setup: patches 2/3 and 3/3 backported onto 7.3.6 with the Glymur Iris
> series. The node is qcom,mahua-iris with your clocks, resets, power
> domains and OPPs, plus a video-firmware child (SID 0x19e2) for EL2.

Which version of Glymur patch was used here?
Any reason to choose an older version?

> Firmware: Microsoft's signed qcvss8480.mbn from the Surface Laptop 8
> driver pack:
>    QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
> The ASUS Zenbook A14/A16, HP OmniBook Ultra 14 and Surface Pro 12 packs
> carry the same build. It is the only production-signed build I could
> find.
>
> Result: the firmware boots and lists formats, but every decode session
> (H.264, HEVC, VP9) fails at stream-on:
>
>    qcom-iris aa00000.video-codec: session error received 0x4000003: fatal error
>
> In an earlier run with the same firmware, a host forced to one core
> (vcodec0 only, HFI_PROP_CORE_ID = 1, as this series does), and
> HFI_PROP_DEBUG_LOG_LEVEL set, the firmware logged:
>
>    vDec_SetProperty_c2(2421): Configured core 1 is not supported, Monitor=88000800.
>    vDec_Start(2951): Configured core 0 is not supported, Monitor=88000800.
>
> WRAPPER_EFUSE_MONITOR (0xb0008) reads 0x88000800 on this part, and
> WRAPPER_CORE_POWER_STATUS (0xb0080) reads 0x2 with only mvs0 powered.
> With HFI_PROP_CORE_ID = 2 the firmware accepts one ETB/FTB and then
> stops responding. Microsoft's Windows driver ships a separate Mahua
> description (qcdxkmbase8480_ma.bin) with HwCoreId = 1 only. My
> unverified reading is that the Codec2 path compares (monitor >> 27) & 3
> against the core mask with the two bits swapped. The DirectX path Windows
> uses doesn't run that check, which would explain why Windows decodes
> fine.
>
> The vpu36_p4_s7.mbn in linux-firmware (vfw-3.6:rel0049) is test-signed,
> so this laptop refuses it (-22 from PAS init) and I can't compare it.
>
> Questions:
> 1. Which firmware build and EFUSE_MONITOR value did you test with?

I have used the vpu36_p4_s7.mbn available upstream. As EFUSE_MONITOR,
is read only, I have not modified anything from driver side for this.

> 2. Is the core check fixed in a newer production build, and is one going
>     to OEMs?

Patch 2 of the series already includes the fix for choosing the right core.
The session error is resolved with it.
I have verified the build on Mahua platform with a yocto build.
I had Glymur V9 as my base for first post and above for latest ones.

> I can test a firmware build or driver changes on this machine.

Can you move to v9 or later for glymur patchset?

> Thanks,
> Marco
> (Investigated with help from Claude, an AI coding assistant; the
> measurements and log lines are from my machine.)
