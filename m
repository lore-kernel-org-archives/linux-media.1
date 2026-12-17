Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515980;
	b=RKkq+kmfPSV0q1hcRldfAW6vCd8MTfWFQecfu/6lABwC1gyr9gOhJhnUKt5IISXz4m+H
	 LPrSc5XywXJHKKMmFfXzlMNiATCkok0JgWkqyuw4j3cY9LHDTFKphyGUecDmjUllPy6ko
	 uYoR9W7trb4HHvrmla6lrLeCueQRrzkqNFOneQlb9UxSmoRunf1dAyle0zZe4IuZFmT1t
	 fkQMgyo4Jgj2BS6j+3hvqG1shCj85R/14jYCauAtuPdXDpk0LXEY0l/T9xj0/kFMvY6A3
	 ldzcOKQ63+9szSytZKNTOu5OLoBgvx3xez3BL3SviDOSZRrQZWayvSDs1rnlsx3ZM8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
	b=JlGGftGYLA58yBfO2yt7apqOKAsQV0aMBSK1MpvgXZNpZPcSBevpTqsLQgSV+fQAti81
	 eyjccxw3CHORYfndWuuGcr+J5u8zt8o3koVwEXnxAh5Te8jB/ta/TuUYCXtqlgQoyGak+
	 ++PjUvJy8n+9NqZ69Jh1HVfMsgI5YSj9QS6u+dMSTfbgbqIdRveK/mJQt98P9laYvyXMP
	 jB36fpNR6G5BRgYAqxihy9pVRClVRtrEuNt8ovpzUo3ezkHJJ7qCQwL3wU+z3UaJk8AHK
	 z1/PQn/hcydCZecrXlZ8pZ9Au/7uyI2Zsum8LBOJ08BYJDTmDmzIcw0Xd5W6MvKd0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A16606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQaU24090554
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:59:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=; b=DHYYVoB7y3kwyVse
	414FVZ5PvG/BC04Zp+rXVKf0lJcQ8bdWrwXrNvxaXhnvVhPMdu/FndUDTDrPsTOU
	BXPqXebpE8s+JLViXsdnzCPRtiTSCF5gKyr6tz/qD9Y6LtcyrqNMpIlvpELMz6kl
	mTyyGf4AyWd5lHtCSd/QGtFEjKRGBXAv6JjJaVKyHhCkaYlnjqiLCtbRNk4hQTaQ
	4kkseg87/TlcHZcw2SakYSjuUQs7fykpkvKUoh/5gFuNAiJGUA4eaXAN0HMR22Zj
	jcEIyiFjB1gdArojfmRYiv8y2N6Qko/jZXmijfKgPrnwM7ijEI6beMtZ/urlcKsB
	dQ7j/w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8xbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:59:38 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1c686e60dso9887e0c.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515978; x=1798120778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=eKOlPTAJ7c+VO+wEE+K7mvIFz/oYpg3zLlru/7lehuqlGXycmrlJQlycPg3czN7TjA
         tZC7EQUx3vzNxHzCZy0VyDr8r9m41d9z3PM8HI+eu7Td7BGKWAlb9nVxxciUwrP0JLSx
         dUtt+0aiC6kNf4S9IVvXOzvRj59nF73qRK4+72OrfLehN4R04r6c3G8iE1+uq+HJ/vPc
         b+fBewaDtf4xIX2AKJVVy/eiV6gl2wdZ4ZGkQbWhlWg/YUUkN74SemQi0qxWthu5T5/x
         rj7pvbdj0QR6TQOacA77bnLM9TALilJzoeYqaafEtFCppmxu2C2YuNzFQetadwFlY0X6
         m8Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515978; x=1798120778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=2SUVvVjrFLhCh/RXTUIeZJCqlbsYrpJ6FVv856iED6998bOc9NUlxj99uojOGYMpw4
         M2l28BHaKu8PK9WD8zITAJXgnkwYqLlYtR4f0l0bdtXOPSYPDBZp6IiUgupj/TNOQSq7
         vMrmVIi6//mGNf59kCuEgO+yZzKoXbEZ+cVR3XENcTbHGgke8BWr5D4b9AJHhNaX/DpW
         tUTlAZNWuO4wsEpIt/mKe+V1mgAMhfQdFsoqdIP4HxL8BEbMw27Hqs7BEGwxH11AyUjh
         7xZ5ePdcnDcz8fG5VS7KxR1riA7dQP0j/kAiIRUH+XG39qaJ7nH7QDE4NEXKZBLXvE2c
         3BhA==
X-Forwarded-Encrypted: i=1; AL+hErHnpSz+zpxfZVa1+ZYdBlP1d91jqhrF8NkwDPzyqsu8yIiCyQOyxZRTfjDzLHuUXPBo3aCDDBdZtnFTfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGksy8WMy2EQvyfa1rON9ijl1p0L/RwqYGu+2mhxFxzD87citxK
	ggGs0FqLv0BER7rdFwzmvomU1mExHvKy6ENtnwOqMLTJMJX52JgutBiojwIjl5LTwbvILf8XkqA
	Qw+4tggDfmZGfSOik6RveYC/zxYI3PtLFlP8UGxr/TkXTiPmS1+U0IdN4Pt0I9Skc6Q==
X-Gm-Gg: AZFdTZehkLFVZIWeRDInquvQgSIiBAJrNL5zAj+iwVUSJZVRIbxQQFO9UqmCi1HfCm0
	0axJiurgx9qwjcGMqykMUCF4SVc7dkAOWmODcUJSlcAH5UsXrL8UkDqyosNxQzmp57rJu4/LXoy
	qAGcqoOthL2AVWO6sB2ht27gTnHJ5ZO/LGwCrmm6O1M/vN1aQelbBlMvHJojPr8Ej690PjARI6X
	SGuGfEWuc+q9AWbx80VaPJqli3BA5OPfB1yZaumbmpeEWUtECgG+jUi4gNHgi9dlqTmThyxT6Wn
	X8gzmowNjR+IF3HWNCdjG2g0cPCvd1c7NxsS+5NX6ccVzQQmpsFDI5XKQwVTZKb0nGP8Hu37v/o
	NTgv59F/Z8tt2QKWB41L9kfWXnId9NH4YvXSJyM1JEZ6ksZWh4/1W5RDSGdEQoTIcv2nDs3imMG
	LnsT24mQ==
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527084137.3.1797515977926;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527067137.3.1797515977503;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm2244754a12.10.2026.12.17.05.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:59:35 -0800 (PST)
Message-ID: <a2d99d6f-2247-4e64-b45e-682af61087eb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:59:32 +0100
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
Subject: Re: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23eaca cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=t7f_R0eKAGQQdc0g3wMA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 6vj1e4bUvfGx3va5Bn8PhMEru1PxWENL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX2cQEBI2/hFXG
 auGRu6w5g8cnTQOmOqPrmTfzkZZz+eKiHggka9iU+bruDOm1WrtE/2NCe/KZcrfjE+tsjX2tueZ
 783RH12mD0udHnJZqmQ/lO4qBNzOniw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfXy5+H3+IAKC9S
 GnHSMjxDDwb3xWy+5WZVvRR1/b7MFFeb8vI4DYUiCLUhSuFEKwfMt7JkcESWlio20MQzCFUAJbp
 zDvpIvbcjVVo43HPmiJPVTpOfaezNRoSXCPln8Ad39fWNG2gNJc9iqF037EJ/q2aKAkCCtr/cmT
 GocYRyki45gGSA1lXRpFROg/kd/RPD6rmfRep02670eZtox4vK9KMJoU1TVYftaqypcNAFZdpqU
 CNJ4JzsJ/QiF8VSgQr/vWrcPSNLu1U3btf8MGWAjTZN0u+0P7FkH5uUpJYa+U+2fbKirL5yadgj
 8UMFPoHqiowMbtEwu/voYXIADS8bKLGetYeMCYig8+EXQcCJtgtb6cGMo2O2c5HPGDgsbXrllI7
 7kqf4n8wsQWtJMaDWdCxAvyIhxj58jYEGtUc6mTHe0YagMKKr4GiwyuLTEf72A8D0t+2Hz7kzQt
 Bhsh63KvZHaPAtkG8mQ==
X-Proofpoint-GUID: 6vj1e4bUvfGx3va5Bn8PhMEru1PxWENL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
> devm_pm_opp_set_clkname(), so the OPP table stays empty and
> dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
> clock is taken up to 520 MHz for 4K without anything asking for the
> corner that rate needs, and every genpd in the chain reports a
> performance state of 0.
> 
> Consume an operating-points-v2 table in core_get_v1() so the OPP core can
> translate the requested core clock rate into a performance state.  With
> the MMSS clock controller made a consumer of the CX rail in the device
> tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
> a performance state requested on the venus device propagates
> VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
> votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
> MMSS at all.
> 
> -ENODEV is tolerated so that platforms without an OPP table in the device
> tree keep working unchanged.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

I hope we can make a switch soon.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
