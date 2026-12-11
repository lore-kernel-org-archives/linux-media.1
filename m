Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967284;
	b=dmDJt98QEWwChFlyWDJfJuHHnL9OkGJ1lrwbjc//lok7L7ZcX9KeCRFXJYH5OsvZLzVm
	 wsR1xVl0rWvoHeEW6i17FGF11mM/W+WFJGtVqYOJ2//fzy59oSg4RZ4FrJLUaW6+o0xnu
	 UM7oTzKvy85ZrnASXcPOqU0BS5x5qSOK9v4fMzWECtHJRRj+rAJYybSSKKHnDUExRa9Cw
	 v6Zo7tNDmRrUmPjtgKBZPZiPuCkbKRuwmp/AmjZlgSHv7/RNZU3aq/1iwwTnOCYZ/crPs
	 7t6W2a0s1q+B1gL7e/9igg1hA2v0+dWhpnk+8CiagM/34hzpYNGmdV+Qb7FMuyu27wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
	b=49sx8hlMZYbePHuiomYz/rZhaQTWOOlckDZWnMu25p/v/Q7de8zSjg5Nhuw1b3E5OzmE
	 igFvR1Gfj38j4wmGbHQbkGaIGymqXVQB6/qdja2nBqBZ5GWhlOzDjy0dciWYf5/6THjOD
	 dX2tbR+KsvwafQWhF5KJ3gIBs3XmnJV09iwnLU/BHDqB3atzTKz5qlhIOkrSHNaNS+oCy
	 g6hzTZIGf6qrxjAFIp03PmWFqwJHH1BsxivGTymo+MpHPuB+KeQBI+C26Pqjc/f3GRW4U
	 r2TWw725SBvp88vzYcZMmIjArj+4XEQBPmV+YOpnFq4OQKWhc4siBuyIEJOlJhVT4/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmlGfgqB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF05E606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF05E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cmlGfgqB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uJLv2975518
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:34:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=; b=WY6AX1HujXOlMcDB
	9yhoqjBxW/cWdFTUHwT5yjUvdUZgiuQY4DXSmi1Oc9wBDyDgyfvWwArLPcO786Yt
	QnGpwzsaLHoaTBoN8qpQBS7vJcC1zVl6/VY8ZFXX8TjAO6VzBUDyDVFsgqJwVhpZ
	rpqKtHalHcYiHLY7Ocz29OaTaci/BpBulMEsfMyJ93CF48NURueAece+yvzfeFD9
	GaTK2sco4ZE4zaJJhMhSBFIJUrykP4TUVrX5BM8s0cobWcJEqobQabA/CRtKMWnT
	4/RflD+w5sHtew5uiZvfbvayUi65ScBYQhRHm8Qn4Yu5swz91rTl9FdgoPHZma96
	nk4zfw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd9sxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 05:34:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so757338a91.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 21:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967282; x=1797572082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=cmlGfgqBV02f1WUeeS2gWRPcu+dJH/uqZhpDymiEMuSOifTS1cZGmjXLEYk4+5QLKi
         DTT0iIMAppam2Ni2ep7dpEry/5WEvrwEEyCI10SF0gnETiVmvHW+53OEXEIU/8X+1XIR
         kvfXTgC3rp4cbB9OldX61cCU6kXJc1C/hn9UjCMkRLF1HsnIStVW6v4zsrl12WNrlqtM
         XUIdc5RFpAwskHIyqpa3e366tMiTJqHgvZXSEaPg7qn4tYsvu8YyjhEx+3ubJyt8bHZA
         JovdjdkSeEwGE38SePkyp36pjePIaVntCOJ9NqUv3wL0Tkxc2ayunv0hghqHL79yqX05
         kLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967282; x=1797572082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=o38owOW9RT1gW20AfAtb7NMmoTFK8l96CmgpICfjiJhj6bRp9oTgDtqIvRbhz5udnY
         6VmRCEyvWI236tYU+gkmV4T891Fjh3nNFWt7s/llXiFBblvT5d2omTkv5NLmyuHZ5KKH
         2yWJd5Dheo0hxY+ki9us+lb1rBcKH0VhZnRWdL1b8o4M6Gl4KebhAT4quNauZ6qEiERf
         rBkkwDu+kRP/T9KNc/2pD9t6HtrGgFJ2qf7Nv/BU3KFr1W2xCVLm3DYYjfJ0zulb8iGO
         OBAQ7G89C8hl7rJ7vTC61UXP7ythRcGRAcP228SeJzQDIwdVtGQrhCW68Y7fQJDzToBq
         V6Hg==
X-Forwarded-Encrypted: i=1; AL+hErG0gje4EgKKXAGNAZLCG2no/GM2CYmKVeXUEG1/4rFtyRkd59DhPPLRycp3WGHc04cGFlUMr6VOf7BlNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQH6MHF9wJv3M4heIVeRzNiQnNGBlzhVzoHNOco22Gp8vzruQi
	1WkiItKy/pwOn/HiHQtteaBceFuDbpmPGM6weSpgSc7l9nXEDM00x/LayZX2tti9n+iGgCjAe7R
	0OkwHv5OQRVg82lHqRTrTgafVA5komq7L+a9UiivxqvijDryWorDGKv4NigjCxx5HKQ==
X-Gm-Gg: AZFdTZfJ+yQXMrpjNzlgpVUOH++XKvDdfHx8Gw6CPHSc55RWyjxux1ntgx4hu1Vj/Bk
	elBGcC5YWg5YU6VKusb6Ed6SvmOfogjB5HnxLzKidX//fPQUvDZZLFLWkdbJVTy3iJjvAakN+Tx
	4KT1YHXhIdqSVFWhzUImkjYmOKZZxJvqTSd5TSSNIQ/1v5UxBYRqrT/K/xVd4kADYt7cTD9vObR
	7RBca2+NPbTrhII5g0sc67m2ERpsUYUt12QJWL8T/2boSWvTTt2tDQpzjtg1iEMHlAufgoMfKe1
	0E+ayfg4l1aVaw7X2M0BG5jbHbtZ1BKbKqO2PRiiC4Z1LvRYpYNc42tTAdkg/GwzzPSkdez+35v
	YF59qvGvjm+gmeoHZsk4l9A6LORsQemx5qn0pDiiT1ejpGsXcoKagjrdD7eoFVlN5uPVU68/3bL
	hQ
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340598a91.27.1796967281645;
        Thu, 10 Dec 2026 21:34:41 -0800 (PST)
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340556a91.27.1796967280980;
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee535bc1sm811898b3a.3.2026.12.10.21.34.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Message-ID: <cce13e40-dad1-49e2-8f42-ae2190fd1be6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:04:34 +0530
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
Subject: Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and
 Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
 <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hXX6TKD3a8eMgIkIs5vHlyPn518-M5Y2
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b8b72 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Lxt2x00cCrbBT_V9EYcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: hXX6TKD3a8eMgIkIs5vHlyPn518-M5Y2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX5FGct0jqkG0j
 SgBOTOcJwtLIIFxbhrXszo3EY2nkFw+sDAOs1i17Xv8y4I2VecXxzblvxPk/wex4covXTQ7Vy01
 Sa9PvF6wxvPr2167F6LfmfaOKkOtcs4PjRLMoL0JPQNndoQOqC3dssEHBFafgxu/OLZQ/as9gFp
 fKoUC4xXxW1kDT6ago4GVOPFYsx7Arfz473A2SqCvXgFnRiuquy1Y49Hj0S4NvgY9ZPripY7kd0
 vO3+nXZwHt8Cf5oY5m0ojDIbZxwpzmkhMwGOlt4+/nB5xrEJ1ZPxOPGjPbrdQBBjxkE6ilxfarE
 Z0Pm9Px/DWcC16vcPbdr3gGS88pyHjpXM5JrbOAI+B5ktApj8R6kn4dWhqM0Av+Yn8cCeZryhPC
 fOKVodK17OMFWGVk+uAnVVb6UxslwsCH7JPXi05DjEYRPe+sP9PUAYy24PJA4uDC710uP3Pqh1y
 kcW4wgNUVKkzIezWpag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXyQQ2NDPmbLuv
 Lk/df3X4iLjQsQlT21QEAoff8vygVRvRn1rIr42nygYbPGX5DkoSAo1jTWiH4lXsPV0P+UfA+lj
 KWup35Tm7b3mxjg2j4raVhPb8EHJbGg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021



On 10-12-2026 20:02, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> [...]
>> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;
> These are the Kaanapali example's interrupts. On Hawi and Maili these
> lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
> and 441, in the same order, which is what I used on the Maili MTP.

Thanks for pointing this out. DTSI correctly describes this correctly. 
https://lore.kernel.org/all/20260923-hawi-maili-camss-v1-7-cbbb42e534ef@oss.qualcomm.com/

Will address in next ver.
-- 
Regards,
Nihal Kumar Gupta

