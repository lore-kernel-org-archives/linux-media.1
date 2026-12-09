Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795757;
	b=xyum5aNbmFgjGb4Omo21PeZp+4Lbj7VUxoR0zxmihOlxfNExDNN+NLmmVBk0BtMe2f4g
	 hkr4SWtuj+Dc0C7TxbW7Jq3LFXzrGHm59beuVWk7cLMAfzmLLcBr3FmjEUxUzMj/eQwqn
	 hVAJDsyKhbqgq99EasboCBu3niskQFL/A1oOQ9BwkVaqZgk8ayLYd3KAongujlSFnNb0z
	 avp8F8L0+2P4ab8qR9aqcIRWTzI7oH4Mggf3vvOK6psfYP0RUX8LojuiVLfmgt6MQVpQR
	 CiO1aCkhxfDDRbo9/obbcYR91nQqVBvAKQ+G9xbJ/g2sudd3VHoC6P+oGm75ZnnPkPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
	b=kcgp0dGdy4kPPkYcfQBHxYTg2bcLwIBtjxOkeLM/KXpE8SexzMwiwk5TeH+8ZJ7Zn+/W
	 qTREJZHs2pTqJLt1+3pJbgxZysCbGrVQLM94Zs7S1eSf1GkSW+MEAjVk//ecRojGN2TVq
	 0VTZKquhVDiAjlp3qu3JLZK5kVj4t8pTN49AGztfz0IeSpQ0IRYFd1e6BwHlcMZBKXUdj
	 WLQ6+47MQF0gQ2ALkrFE8mAj6CAkbKtA3NoRaanh9NSR8Iqoskv1Y7H5AHU2WAcPK4DlL
	 KH0JJ/mLyheClM6W6i3BRqCWXNhWJkN1bXBr7uEXNYvEpn7AsXPgFi3xP/KJHlDQ0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UH/j/anM";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970EC606A338
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 05:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970EC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UH/j/anM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bA+A1wyd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B93xeSa3467928
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 05:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=; b=UH/j/anM0Ra0nGRZ
	ENEXJe2zYC/1TnutD+NbYZe+pCiE8VEfmbTjtbHEfr1DWioUgCM1IcWMwYMQFwRp
	OyY3qQez2YvNG+OhED2OE+UJSjnfr1UUQa2p2M6AMV5FB9uIQBjW4Mo+mzDyxLOL
	LhwDlNzzOO2qhR1IMH4EptdBUWgDPaoOiPRTa2DLwDV++Nz0Zv7DMx/hkNWdPLnD
	866gZX2FZO7ZZXzxtbzXU7a0ww7KBzodLgND2wTYQFOBJMCbmtlB50TRRgWIt+WX
	w0yFrqPHlM/Xr+qLRBhZrvvIOHwp/KYUQtAUBNFXQ8JvZ9BK/xoMAbdjukWQMpvE
	eTOnKQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh91uaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 05:55:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02547a462so1206655ad.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795754; x=1797400554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=bA+A1wydypRmjSc9/5+86QF6as0GCuGrCxIPvYlkK+BSRdqA73X4xK5M25HB/SXH/1
         LumcHy4LB62VPmgFUD8R2ZvgVNdNSUSo9nOXVqC7v7HOC/9vaIr5JmFD9l9pmYRaOODu
         b4xI61s+nAN2ycaOkDCm8H0pROtfl2sMZCq/fgSw7O+v16Spx8huOHxLreip4rG4z9Nz
         PKuX+sJSC+zo/vwywEM9k1poBaqjpP4tN+Qh3m4lXojBVKn7xBttC1iwMeGIOdX9b949
         YD0MNCwu/l0F5eg6TlAxkaDtvHP2Hp2ILFIkAJgQYMLDcjq6xrYlTOpOP8rmpyh9l5ao
         ieKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795754; x=1797400554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xo/3AOOOXjfZEACydlQ8QRewDFd99qTLJAX8Dg4bAQ=;
        b=2Cxwoy7TkrCYEJMA86yC+ut1r2W7bc0Aj7M1MsBSsfv/JLhcOwWwm1SULnZyer+g0i
         W9xTuN0SRtf0EsxYdi24IsITyVXy/hcVyyxKdboLc6GvchKmdPhial/d0DEHbNtnK4B6
         2ZcR5vc+fijEyYwofILiKke2HNOqTDNnDq/+j82pgyI9hitIPqt0q0yMZ9OZzrzGm2SN
         QK9lXhaVGM5r6N66Allavo5rlcATE/ogRso4QfBPWsLpmnIdr+bSaW4Ix48aiwtx6ER9
         ZnxzWCX/F4ZrUdk+uYa8pZz+0DhMN54nK0octclYvbA2v+LptSZ0VKLP3tRIm48u8tPV
         UN+Q==
X-Forwarded-Encrypted: i=1; AL+hErH3wWzg+ePYpIpzLkn9QMu6ugyT8MRpY7mPr2b8LzMj8SyRWJB7764+z+SzLXEptIs5bZlNmB8cTZ4Z2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJX0qzAWCCDiFgh9piXB0GpesWKCM2WTsClVS5Fuc3jcAV6xMl
	c5L8gjowqRsrf24p4q0VLuqLz6BUsZC4xB93d/PYILc13XWUSqI+rrQVFT0e0ahfrQ1SQy35krO
	Ks4Ss6dD7Aea2OepBuZMzC3Ve6xeB4z4Ij4bUG0SD/w2zdFlg+twi2M0p5+Iub8+ikw==
X-Gm-Gg: AZFdTZd9C8hdOJuB4ZENRWNawa73WLI8kp9u9FQ8hOGdEaxZsUrnBQ7blaQcv7TPA+y
	t7gCjeHP4YUGbDUZux80vAcZgKHDwY9fkDuo7Mj96jfFSEMEv6tSEWg3n57jsi0B2ibNXvsVgqa
	qaQPGTNKJS6oyEfT9OFZFjK3Vnd097gpMSEyg3fvvKB5ppWihoKcWMEyhdeP4LZ0awF9WWseErY
	J0GiaLw77OQelB9llvcDvlbrNzB5knFkamRvGAtuDeyV4SzyWRR5cSjYkHUXSwikO3WGga2FRxA
	xBxSkmIxflsagHVOk4xDtTX56eudEtb6Xr7k2VArx2xWa/3A7rB+F4E9ZjL6HaxgYNCEamO+wed
	QRnJNoNG7ETHec6jLtu1qXcbXx+5apdECf0X9hBPPxNlWUJ1z6IGGZ3K4RwsCF6wSjwOBYYeElI
	Pa9ks4ncc2wyiVe+UPcQ4iTXb9O/bLCnaB
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140445ad.0.1796795754403;
        Tue, 08 Dec 2026 21:55:54 -0800 (PST)
X-Received: by 2002:a17:903:184c:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f438e8a6a0mr6140215ad.0.1796795753914;
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Received: from [10.110.97.41] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c334798sm8357135ad.5.2026.12.08.21.55.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:55:53 -0800 (PST)
Message-ID: <5993fd9b-4570-4d20-bb9b-980ffee9e785@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:55:51 -0800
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
Subject: Re: [PATCH v3 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
To: Rob Herring <robh@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>
 <20261208154126.GA373793-robh@kernel.org>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261208154126.GA373793-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18ed6b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swvzy3COHgrqm_aUyRwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX7LuR/NwL1W/i
 KkJrvzkbq/WmxFZF4R/jBHxAmZKHG0ehPEm0w1LqRaTb483Paf55wTMDf67dWR1fX2bZzFWCYYl
 8oxwqLorid4LDsTtiJAGIas0OeJImFAmsjGuNDT0bg4copzcl8ie7+PfMiN4V+GrpH6FuDCLZy6
 dw1c2VFuC1zOmsDgwl7LEio2T75eu3IC27tVL5/fd7NYZIvb0fqUv42FRzWtDDHn0y2yCaDdei5
 SIclGKaiaho098vzl87GAEADIPfOltcfxWfUxRARzJfBwOlBhj51Fj2/d6sE58NXERY9BXgkaKF
 dEjqM8Bp+Y1RkMaOlxikbqNkiLsZX54mmd1k+nZvDm4cwhDuNyqNm7YvOkKnh6BmfX6J4qlEe63
 IOWECgrf1vp3jLdV9O/F7Ce/cGY7rvbmLc1v7gb6Eo9ec/HEaGOB5r8/WO7eGrRuRDkG49u1fqB
 rMPIxQznLzT192y3w7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX55s/3e97rXUl
 HmFC9+rGTlnSF4ettfyO7HdiB8/+LgEoHsjPjdTUGI0wxjyybnZslPLugMPE+/V9cc9lw5wlRuT
 IBKruQFxvJMcG+XYi/qsPokd65xU2MY=
X-Proofpoint-ORIG-GUID: 52ftls-SprWa3yGk0TwMP47cSUcZRWDI
X-Proofpoint-GUID: 52ftls-SprWa3yGk0TwMP47cSUcZRWDI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020

On 12/8/2026 7:41 AM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 04:00:16PM -0800, Deepa Guthyappa Madivalara wrote:
>> Add a devicetree binding for the Iris3.9 video encoder and decoder block
>> found on the Qualcomm Mahua SoC. This is a single core derivative,
>> leveraging most of Glymur data with the clks, resets present only
>> for vcodec0 core.
>>
>> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
>> ---
>>   .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
>>   1 file changed, 200 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..5a96fd4ea08422daf3eb0fa832a75a4994e86ffa
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
>> @@ -0,0 +1,200 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm Mahua SoC Iris video encoder and decoder
>> +
>> +maintainers:
>> +  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
>> +
>> +description:
>> +  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
>> +  decode accelerator.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,mahua-iris
>> +
>> +  clocks:
>> +    maxItems: 6
>> +
>> +  clock-names:
>> +    items:
>> +      - const: core_iface
>> +      - const: core
>> +      - const: vcodec0_core
>> +      - const: vcodec0_iface
>> +      - const: core_freerun
>> +      - const: vcodec0_core_freerun
>> +
>> +  dma-coherent: true
>> +
>> +  interconnects:
>> +    maxItems: 2
>> +
>> +  interconnect-names:
>> +    items:
>> +      - const: cpu-cfg
>> +      - const: video-mem
>> +
>> +  non-pixel:
> Nodes go last in property ordering.
>
>> +    type: object
> blank line
Thanks for the review. Updated in v4.
>> +    properties:
>> +      iommus:
>> +        maxItems: 3
