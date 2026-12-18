Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593484;
	b=SOePxA2NQ1F8waIz3iEngWa+2uG0sv7DdYkcBCSA7+uQw1ebkLjD8Fyg6SH/fbFuD9fl
	 DUt0VVp8hYbCQ5RkY6DO+OGhGLu9ZcnF4L8tbg5pZSiHhjZMxraVVqSkqNfr3GcYWa7xO
	 EixNClLBmesWdCZ6XvGLqUjVoAhysWxz+00fgK9SF8upwSKUhuNznOUN4DPbvd+QYl0ch
	 pFYXPO9tl32HgHdy2lXoBkIoydlGV2zFWYmXouoO5R3ec+j2fxGjzNtr3COdmO535bCOF
	 mn84krR7wv3rH5bwA+niJD9FnOUzXbRPzLGll+LYUwWS8wIOkxdC7tYrLxr0OPfxU2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
	b=2QEWPWohs/yLVgS8eLeo36RhRsN2VVtCHAvE+fzzUd4E8L1Er8eKZnVs2nP+i3mSacdE
	 yO7AqNSdurzJZDna2YIABaxl62XMR0gObA9teesALHvK9WvROs6CzVZm52QIOEeHcamY3
	 fvAf5+Uef1C8/KI15eXns6F0NPZn1l6n0FzqOJxXU9VOqHqSsxL1T0N7lyRz7Gwk1H9Rt
	 q7SWTlwEOM9aE/UkfuaAs0xL+Zpr0vPgkUmODY53OCl4/mbPpq+08SsCSgDZTyJEDo+dm
	 Ecbz1I6EClo36vUQw40eLpPrP1onzlzO4O0NI2FGtlqZazi09uQ85PqbuoCDD3/HRjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TC2QxiqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhTSbJKQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30423606A32F
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30423606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TC2QxiqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhTSbJKQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwPE1470327
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:31:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=; b=TC2QxiqENDrRt+uP
	NS4Qm1vmkeGvHqJzCk4TFk5dOJT+XtcqNrbIeA7Fj7gbmJSKNf28ytRiHY5k6KRt
	4SvH+CJf/bhH7BKlFtZ+uIniq3kAya1cwHbA+Lrf4DaDsyLIFIB9k7VP00ix+PWg
	Mr8mynUyDbzaa1jaNGbS1JoFZU0RfQfiuguyyb6h1LVwoVLzvlC9Ux8EHthUjWhq
	eXbsQbiKaTMzzxINEGhdRGV6kxUMHQC3JRU4HllT/wKPKEGh6wjc8uWXSB5rIwZV
	8bQCQnu3sOx5FaN7RuzMTJlwrnpQV1JMd0o8YYcjZGApsmHLpHBY42+wlStQt9c3
	mtYdxg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a1xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:31:23 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso81839e0c.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593482; x=1798198282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
        b=hhTSbJKQfRSpVkpFi1+YZVbrjtTWRZsdEYowyC6SeoRHhvsZaWOUKPLjQbM4gy4ken
         cOFFGNgovy6JEz55k3amaHY3w4SjdIsBzdNHX1tFIC+3rwC0Rr9SABN1vcF5DzGAYQaj
         EpWQj2nyApK6KdVsYhJBEvSjR9aQOpqb2lrk/VJDMF6AlRokQhi0Fhrwxl12w9fOZnA4
         MVknc7JmDVl8/B2iX32YpDSgZEH8/nFT4baWYnZ0QIbR6wtTpumT8L2ArNUE+pQqEGwJ
         FabXS9wM5m/kaBAdgJiOBrzMdetgcffxsePzIHkZOiQFHU3z/i49z/evXA7FHE5M5kQ7
         xMuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593482; x=1798198282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uLLxCIxChZSNezhDBj1R9D0FNGC5OKggVAKAxALfvs=;
        b=SIFM/whdGnafgxrFBNvgndMK8A7vE0kXqFf1PIwMI6/fwOMGkHWb5Fr1Pc+tNSGIvt
         BjrUz7AO0jpmR61u9Ki9YG0g+A+QmqRUvF2WYsdpMJyiXBw9zOMa6cTweDFCtLe86OEb
         Rj7XywOkhB9vFNgn2oGWgcRxOkR1NHtqojo7scKXMup0HyLbcCgiTh7rksKIeuei7458
         EMTy4yIGgKlPX1NnPGZyg/SNksPDB8W6Fb0+Ut2/pok9Tr8CDp8mBgccIpT45Ct6Sakj
         fzHLHF/xxsSw/F6APG8EdCqMdLi1lGTYQZ6bqRm3s+1qIQSGqYCvB5cCt5FLJ9zgqSu6
         uAvQ==
X-Gm-Message-State: AB4q+uF3SoswRp48i22gYuNNbqgd/k+K0whwhq2hie0wYvWlQc+KTFBq
	S8YSRCkP4gXrW+UhHbHQhjEQpkpdMHyioBPExkZH9ccVvQoYOYy5Yk2CLDOv+pvdFerjhHqc2hF
	1TcyZ3aJxRlJw62+tEqduf3HxITVxjD3iIMkS4aJzmXUqfduaCEdJ+LJNHVlPBJ/x1w==
X-Gm-Gg: AZFdTZcwgILeVO6w6qRse9cpkalzqQLBjXI4QzwCPZD7DDUUjE3leNh7IbHwpZ8hLeE
	Dra0iTHX1Xx1beNg9drf+iYObddX1yKNgE7TrKugarM0pDklFqoadBXNGLq+WkRlnwJfjGtvxwF
	MFXxTdMY0NJ4nn4YcoEVjtO2ENOvVvCjiwh/KsZmgS7Gt1jGUQP6LtZ/lxPEAgaXqlJwhJrpJhN
	9hnnHqE+UZYqiy3hgM7GV7hhQdQ0EaNeOBEnI5xhadH+MVOgvqTIKR8+jSfW4HgRjQATpG2TT8Z
	p1UQhw2BSrItGbC0Axs1HhICw8EEPtLxYojjcsfDVL/ZIFUD/dCu3wNoNz3Ls538Kom4Ashzs9l
	nNR5g5cGuUdTgMnowm/zVa8RG1dSYrEseLPi1mnOAbiTI6J/u6QDrQt3WoFrf+h8eGcGxKTN7rk
	xHpLjw3g==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2633592e0c.5.1797593482306;
        Fri, 18 Dec 2026 03:31:22 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2633550e0c.5.1797593481165;
        Fri, 18 Dec 2026 03:31:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90815sm256837766b.17.2026.12.18.03.31.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:31:20 -0800 (PST)
Message-ID: <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:31:18 +0100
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
Subject: Re: [PATCH 00/11] media: iris: add SC7180 support
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX9o57E20w6RDd
 xhOIetQkYMgVTwdIe5W4vc5q4E/7jy7FKEOaaFLHqKiKA33mDEOCoUN4uyGIf5PT88Kpwd0hQDa
 NCEgS0VnYH2WRnSgE9vONRplkIjlpCy6FdRyu3xw9ewPG/ZT2mWSnl+3r7UJutGXpzk9Ko+YRTi
 7VpMLtKBcw62hQT4ss7h2meIgUpOzzOzp9TKG6qNvdQk4iqFXSR5BkrKB31AQFKLrHfdkgLrEFP
 laMrdJ+f+xVLDdunyob4yx/mGVf2sykQu4ykEP+YSDSUbwhezt/RHoRUGT3K4wuVVHumg84iA3G
 L/wSf9O9kLA6ngrhrGGgx94r5ivVfK5VpWel13P/BcpEYojA6sc5AtfLxfEb5SBXnd7B6iW6kLe
 x7zlZ6Zkph98/6E3NsdRwZPu/8DNWo/c1OlQTCjtJG96AQSiaqKmQ2/wlu7jLFdCiJXroQ1oY8r
 ptpTTW2wDPO8GxOsHaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX5jj+SmGgFIbS
 FKTOWWZJ654gQBfQr1dEsMdh1oHGa/zFljCuERpohTLD3ZUFr1P2eOWyYylJv9twc2Pgz9IU4b+
 VpvzwH7c8EloA5SiSEPJka4OoJyUJpo=
X-Proofpoint-ORIG-GUID: uu49pTXOfmesSDzDBbGIKbEr7oKY77xZ
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25198b cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=ZWXULbhTZP1F6FOqTKIA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: uu49pTXOfmesSDzDBbGIKbEr7oKY77xZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> The SC7180 (and QCS615, which uses it as a fallback) video core is an
> AR50, so far handled by the venus driver. Add it to iris: VPU ops for
> the AR50 register layout, platform data for the HFI 4xx firmware
> (qcom/venus-5.4/venus.mbn), and booting that firmware without TrustZone,
> which the trogdor Chromebooks need. Venus stops probing these devices
> when iris is enabled.

[...]

> On SDM845 (RB3, with the DNM patches) the series was tested with both
> the venus-5.2 firmware (VIDEO.VE.5.2-00023) and a venus-5.4 one
> (VIDEO.VE.5.4-00064), which the RB3 boots fine. v4l2-compliance passes
> on both the decoder and the encoder with either firmware:

If that's any useful, my sdm845 phone uses 5.2:

QC_IMAGE_VERSION_STRING=VIDEO.VE.5.2-00051-PROD-1

Konrad
