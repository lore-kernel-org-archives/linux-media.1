Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421519;
	b=vnlNYLTc+GZkk7KQM/2N36WxUXoO+X6M/TAg99BSqsOdYrtfXIwoRVss5dhx8MzdVzFN
	 vTlsW3+anEmhXRksAbN84xzs/4doaI3gAadeakG5UGkSGvULYKtLLBPw/RjOIDgOlNhya
	 eHV8SXz4KNhKCxUNZEfdRPrNBDrYMx/D3TWSEipTJfoelNCh12nbv1kQUdECl14NwQboB
	 gkzQhsXefo42AAkizgA3W/rGxpc5GoE+PgZX8pSxXf4F7l+0CBMMfKmFZHgaz1iR9ccY0
	 Vy/MM4CvqGJ70FtOgq42pSbVoRvi/BG6XlqdX/YwohPsS8KOdYLghT4WkhoIGPdVaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
	b=0775/QJmrU67Sebv8hBSFqOErxgpv0/W/OFIl7IwF4DcLdA4D3Z7Hs6Sv8W6b5vOOBDe
	 3QkP3CZL15JoWWzBC30tVatgqSDL9UxdhIjoP3jL7DUkRfH1kiL9Zm6zhyn3xUb8oOTtr
	 nLB5au9QG7xdb/oEYoGbT4tezD86bzv43BsOjWl7tka6MeYER30A4Ymxd+zAuEmW1K6s4
	 YZI15tf4mAJrQ6Hz7hI8nMu9s1ucb/tEQ1fN4IoDviH75yet0E6klaGGh+rcjCuZyKQj4
	 kevL9DEYM6FHGymA9s+FP5WZTqO8SJ0xrxuJhRY+i4oxW96RnX9OSaNNmmswFcQ3liA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E112606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E112606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKjC1405487
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=; b=L6TFe5IEip6I5gvA
	52kZQfD5C0wQr1Jc77ZhnGQj1T0PlWBp7p/R0IPdO59vY2tr1fR7b/Cs/n7RmF1Y
	Lfy0xyemWTDAKEF6T03k2+8tmu4yopNszrwzwQGts4mBM5YbjqrfglIUF6pitOQd
	065xx8nX1yuEPhNEOXs/8VfeLzaCnPHysn6S+6pkV6tBT1dncxFlC68QPXfxW3aL
	W1IMAHR6o+2BDL4mzYkMmZRt+ExZRZtvZTPAvjCeRMDj/7phugrrbosgdT+avhkf
	g4tceygFwA/ZohuR9PnnD40FHglUnnJP9gqfFdD9limhtPlkuGnzUzBxMAfJxNgv
	TuUxXQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bhx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so2289041cf.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 03:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421517; x=1798026317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=Yq+7tRDdfzN/IO0+03KWjoc2QMWFh2ZE2EBA3d7R2/vVy7xbUTdnZY6mXoDXToHqiL
         LTTDS66b2Rt64d5Fk5YdcHXFliH+7F0v4uPcaNQ/XK3/r3CWlvGWLLhCMvTQL5niJBhv
         f6BWChR1fG7te4dYGPA/ckOZyS/6hy131avWULHLaVXT8cTOTVniJYL9bZaIBcKILs4T
         Jrl/ju+B/qDErLOMyCHXOpNvWRJ1b2kXU2IUGtn/PkQbdj8xxwlzfIgpuWQhsxsYc02R
         myhPSNA/Z3VFRTuXYMis2hqT7f6pCMTLUWPCro60UTnKTZE1CiS0auXGBztaDgmrMvyh
         c5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421517; x=1798026317;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=Ji9Kz64e4hmejMwFMWaFCW711q/hajWjddGhawOUpnRR8LjGxuapeKWmMWLdYstB/I
         KF+B9U6k7pc0eGj1gh8EiN4JJODhA7vsBQkkWrJb4eCiTpjpEAI4/e0X5bvaHSCW+jVA
         mCTlocqbtYlG9rRe9O2wJBZOdhiygaUI1yxI1vVx7P3vk3SdJcnO6TqZlotm7UTCLlok
         XjrfHG5gbrtfx77AkA7eseba8OAWuEIGOOwC8M7H1O2UXkyt/0cP1KBSlqIQmeDrUT+P
         CVs8eozRUXKcdT7PPEeMS0DTeCYjAiZWjzkgbXJ5cqDfC2W9uxsk1HV84MmV7OIaNZHK
         1wTA==
X-Forwarded-Encrypted: i=1; AL+hErGNweutgMlEQ7K8w+FLsKPkqY+mS1CsGufwvAfGcYd7CTtax+S6xcSwwjesta/kPqs2mW64n6e7CvD6PA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2kxVNzDEs3xV34LuDxxupgAzIKWl3PwGN4q6Z1MyWnXqbewcG
	N72PSF4QRCYKcRua8QuEX6vcH7uMVRKJykNpo7X1Zu2cEa7ig5YRjfPXiIMTqGQFFEKmus3ZIwa
	f0oTRYAs/7xaUQulqTqbVDFpeUW0w14iDFjUcfbQbvR2F9XWgXm7YoPn/1Wcihn1mRA==
X-Gm-Gg: AZFdTZdB41r3qe61N5aQFsYbpMTXMDDe65RXuvj5AKoblkTadOmcPOV4ltIGMtzd2Yx
	GbXjhw8zSb2tApcyz3wH51wo6JlO0ZFV5Wjk0XtA8BM+4R5mFLr01vD5ot2MdiGBG/TIqJ6nvE+
	vLE3yA4UTmk1O+ArfvUvCrNX8AdmOflRKSGKAJ7oD2i5S7FCA9cRneADb4L9InQQTYI8PXBKJFc
	2O1PKWcQcY5g6O0/asj6PjEiQHVunQkYVYybBQsvz5tFW79I7T6HKSX0l8smvo5ZLAeQ5SEjv9I
	51Ay6FhqA+ekmE585gksZUIytw9Xn7tE9Qm6UAbSr6mYpJIquqV8oXedeGEwvrRUiXyKaIUg+WR
	y/eup90wwQ/cMyCccRj6OQLJkvTDYvfGn2G/rztjKP9+cmDk9zNeeBrdV8/v+sr11RulVBk2VOn
	6g8YvPuA==
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547711cf.1.1797421517059;
        Wed, 16 Dec 2026 03:45:17 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547241cf.1.1797421516497;
        Wed, 16 Dec 2026 03:45:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1655590a12.20.2026.12.16.03.45.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:45:15 -0800 (PST)
Message-ID: <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:45:12 +0100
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
Subject: Re: [PATCH v2 06/10] media: qcom: cam-icc: add the SC7280 data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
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
 <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX3SKliaZRm9VC
 QDG/PFid6STQELCPZhLrjoOzscZqbY4UJPqOIpaLU3oqAjJa2EVUOHTMkLrb3+XulJuYrPFGov3
 FAVVsbdAwJF1nh6oEDGyoPKWwZ7Ucpw=
X-Proofpoint-GUID: fKspEvbdR-3D_mvURQ59mBwBi2ocnOVd
X-Proofpoint-ORIG-GUID: fKspEvbdR-3D_mvURQ59mBwBi2ocnOVd
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2279ce cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=avqripbPL9JD1tTPbDYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXy39lAY4dW0y5
 D3SDubNBZFvmmlFNmYS51sZNLtlT9owBL4PASURM37wrtVyy92Nj317lPCgP/vgNkFDYRmPOYRy
 KShF47fP7HWt7Ba2Is9fAuIoKloy8ko06xFJvLK1FZOLgq43kG0DIFlJgQZ1rI4OEkVRm8587h+
 EbECpr0CSiNt8JYKGuEBJG4TZ2WT3iE12jOs+XocIAxFWiwp1nPpEuTE1Nt+AdrN9HAUbhQ2/Ig
 2fmGMCafQ/pHV9AthODjuGQyiMo9h94h71FcR2m2TmNwXaYHmlvHAUx/+gI2OicCLlqmjtaMLCQ
 SHBHsCErxEF1t0Ylua+5mOt20Kq/cQ06ZkhNpwgmNN/22cky87Qa5S7ze0NZ6iSyi7oqo3gR9Qs
 /89wO/tLgOVr0hoyyVKlM5Y66elZhAvPJk7ksoXMcaP4Usz1+UxGUWixVlAudkVPU6kXWqp8ueP
 M7N6wciO4DY00A9lAXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
> error interrupt sources. The port list, the rail levels and the QoS
> values are taken from the downstream camera driver of this SoC.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---

[...]

> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
> @@ -0,0 +1,134 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/pm_domain.h>
> +
> +#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
> +
> +#include "qcom-cam-icc-core.h"
> +
> +#define SC7280_NRT_NIU_2		0x2600
> +#define SC7280_NRT_NIU_1		0x2a00
> +#define SC7280_NRT_NIU_0		0x2e00
> +#define SC7280_IFE_NIU_2		0x3600
> +#define SC7280_IFE_NIU_0		0x3a00
> +#define SC7280_CDM_NIU			0x4200
> +#define SC7280_IFE_NIU_0_QOSGEN		0x4700
> +#define SC7280_IFE_NIU_2_QOSGEN		0x4800
> +#define SC7280_ERL			0x4f00
> +#define SC7280_IFE_NIU_1_QOSGEN		0x5180
> +#define SC7280_IFE_NIU_1		0x5400

These are file-private, so perhaps REG_xx instead of SC7280_xx

[...]
> +static const struct qcom_cam_icc_sbm sc7280_sbm = {
> +	.enable_reg = 0x2240,

Downstream documents them: SBM_FAULTINEN0_LOW

> +	.status_reg = 0x2248,

SBM_FAULTINSTATUS0_LOW

> +	.clear_reg = 0x2280,

SBM_FLAGOUTCLR0_LOW


> +	.clear_val = 0x2,

= BIT(1), please

Konrad
