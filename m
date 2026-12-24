Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106140;
	b=cth4uD9z6pmVPuxlH0j5cL44dfTVSKFT0XbHDj5bF9osufS3tGNcjwgjr768cwITBzre
	 qyKOP7Dq1buxmvfFvl12uy6QOmdEp1P731PPJimQ9sgU8DmKyUZS0HZfJQ7jaEDj/CfIe
	 Cytue+46MKnTQT3GRCVIY5BObIXb0mVY0yt87J8mtZF69mams61gIfl6C2e9Ni/vuCFgY
	 iXGiP1GpIPb1ZHgQRAH/HLfLjQClkK+kUIyObHAPCRhFICbBfHV7EIxUk5P81NgVOl3jQ
	 1d6Vg00v3KqkmS2L2dnq83HbnTqZ+p9AkLje7LyVW07Wr8LRUrHnUZYhq5GOVNL1fxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
	b=TKysC4ry67qKv4Z5ecPPtheQduXH1TpoKH63pZOvJNyY/Gx8z9DpmqMIrodPyah8fq3R
	 sGS3/J1b1UC8BomYskHDHuU5Zml9NchjnrLeqmeuwr701awkkeFoZAz6NW7K4HPTQE3sN
	 4V0WeDFwdQDfqpVeck+TSm+dQ1Zo8QFm7lKQBGpwH77/TQti+jXk/XpcwjbSH1M173IUH
	 KHnZjwD+3mTwnEt4Q+oOMP0+vYwjIBr55kyRqfC0MBA+Vm0vqEPB3ZuagVtbHbV2sqmCX
	 f5G5NrQgJK0orUc1o3pPI/2cu2oo+WvoKXwzM4IEoLB3mXkk6YPQ/COkepVsw+ZkTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DB5606A320
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 09:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DB5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KzPBQGcS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93qS62177274
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 09:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=; b=Cgd9Z6o4TipG2Q+u
	9/cvG9i83zsEdXjnTYiDsy138PfPtcBDO5w8aak5vQQzpmtLRzNVzfRSxFmjgCoD
	xP3TZ3BKhNOWAAQ07D0NdCFcAFKKNJDoynYmSF2/3pE74TfwEajant8GZxiw81wa
	PBydEmZM1Aenq7/COKyenMg7le8L04ccN/6U+AhoagWAB35mjqGkW7ZClbuz7XRH
	5fmBXDqAecfoXVzcvecujv1AIGVQU6pSKyGaHwcHTIkxf5+mHjpCTmrKPhN6hgFq
	FZ5QKWsXHJFWG+PtadlpJaghvg213o/0bMs4fRK5OpRPb/ojfdnlNbEynP4vYLOv
	2lB8TA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yv80a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 09:55:39 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce46129e938so651798a12.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 01:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106139; x=1798710939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=KzPBQGcSALRH7PBBXTNDxq7W3tP3qNp9IxDvTDjobgS8bAkG9WZ6dzs2pEA1ksuOlm
         8CBBB8MUcVTgdDS92BjRBd2teDW2PUmyhtR29HXxI2Fq6Kd16jPH36sj+gFb+KLTYxbU
         AUTH/nmNYsglNEFrvvNqkRGhPOA1uUM2mh8S20UZ8eQjdaVI/0wDKUbASFF21Jkm1Bhw
         Sr3P8djQ4T6TVRXxA/VEqkAYhtAAao3tAWCdzAiV9lKvduYqf43BiPmUIPieW1QRYONk
         I0fvJQcfmTehli874KQMymeGQj+8s94MAtel30KYpNoURh8RJbS2Irx7X1m8FEq+Iuqk
         pEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106139; x=1798710939;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=SktjtMr9m7J/kTTWTKs4VFhCXDFDF67WX0bDEcRMh3157VZDm35417O0kGZylcM/lw
         EPPk4bO/nTckxtYyUjVnSqfGJb1CztFH9y1W0cc/AN45NAET59I2oUJo1U5L+ZWNZYaU
         NYStmwGd05IohuDBYXmju82WB7xWP/ThymyCcPwh5unMWKqG4zGHRyA6Jb93MHJt1U/z
         6HLu72aqYJY1hoIhqsxBuT/2VqlZ9+E0b7iLpqeksczpdsauWYvXOCqW4wjuUpz4uRhj
         fM4Rx489RZpKcOiy4Pxoq8oGW8iOlXhoW3CYUCyt/Hy/uuwGHY3SgRqEi1N+zgC6MroJ
         sXqA==
X-Forwarded-Encrypted: i=1; AL+hErHVjTtQpkOjf+muEYHBx0ATa7Amyn07RPMuJPROtr6xmIG/qWW/dFdB9rbXBXi+w2B2xDI+Vyaru/DyAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3IJ45fN7VMyCzN0wFrpoAG2os2i3QKY5brT2YqhsDwibfB1At
	E92o381zvg5midzPoAK0nKheXqMRQIyi7RPTcBAJ1EDAWtGc6GT/askz5GypWxIuboLFKbOvL5P
	IwVWEzYkFKWoTKyGv78j35JZJfecMQ2ZUccfJ4OdcE5RfYjuT8Ab7GPyLuUEwpTHAnQ==
X-Gm-Gg: AZFdTZerK8g6mNLMp21d9E7PCJ6mp2ohRy4bpRg8TPInjO81RWgWjuxlbsbznWw2ljd
	+q7hRLYyF3M4fuFvgUKlWLnPfGJLFROlRgYg8xM7F/v/DA6EM54Vd38yX+B+WEZzSGl65K61Vwa
	DR0dwDF/9tvNa6QkBIm6tm6PlNgUgNAct4V8++KrxXTArbB0IuD+okUx7guggGcCgsl7B4q+F7p
	FGILx2VOtfSVSgMbTrr97p+w44eW9HlKNNq7Nn2Ak+mw14r2NgTcq/7z8N+QheSTkKeS7mDOEk9
	7xsVukTZstvlr7WEFMuj61FyTqcoFU81rgr/3iN2pjZa6BENWyfS92oF9Vmu9BoS7SLL/OevlRN
	pmJBzbrwRGr8qtFBgeFvMasYfQUh9Sv71te3X5TAbLM63VgfI6KCjcag4MsLL8aXpGo5FCA6/yV
	KqMyxHg5IYL/ej7kgfnrc=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283421a91.49.1798106138725;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283376a91.49.1798106138235;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
Received: from [10.91.115.204] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm14026658a91.8.2026.12.24.01.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:55:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <81899516-cf68-4afb-a813-1521a767ba8e@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:25:24 +0530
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
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
 <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Language: en-US
In-Reply-To: <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kxUAo6AxTkWw3ckyZDGOowNsnSOpTe69
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX4KpQC0t2la6s
 B/GwduOixSvpgNcKi5fInwWg2cW1Z7Xrv/4qF8xXJPZAAXE1cSGPpND0dNFnSQYgn7PsFL46jUA
 mcJCxtiPnWMLNx7rH5xlBADRLYZXZ5zSERWiRGJC24Xq5VewAXF7jTYPjFnfc7MzrZRe23xVK/i
 zXauweNUL+rJVwJjem/Qrtu9aVw2MCaAx85KUbdHjNi3leyTBDXH9S0yw5QOQ9hevE5pLSTEtMZ
 j0zfmtNtUrl+/MwNBvEXVh9afkYIExmtC9ZzU/3zQl+jOrBUNlhdo1NjEb03+Qt8nx3egEwBKZo
 PSvHQoAlg5dvDz0SrnLurijF7ECbbkRXJF0mCDRg/3bhXWGEiGTRlKM/LJ0HfujwSx+Z2tf9w77
 MI6Dk/4qVNOllj8rIREiGrrM37SfvpBnfVDpGoDCmCx8BO7pcIEZyT8aiLL9KTpeE2VwjvNWF/q
 7UWRYgFyGt03Rzbc+bQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX0K/SArE0s9OS
 30PJnMx6nJDVAez/DlWNsRhRcy9GM9yBWxq0MkQlX4VDDqDvkbidEfxcT88RGUMJiV2SQO2RbKi
 Y28hQ5zkbfRIFt/zpV0bhctwh6OA/LE=
X-Proofpoint-ORIG-GUID: kxUAo6AxTkWw3ckyZDGOowNsnSOpTe69
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cec1b cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ifDcVXwDOcBMfMFkqWMA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039


On 24-12-2026 14:39, Krzysztof Kozlowski wrote:
> On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
>> +maintainers:
>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>> +
>> +description: |
>> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
>> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
>> +  channel used for power notifications. The VirtIO-MMIO device is described
>> +  as a child in the DCP address space and references the DCP power domain.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,dcp-power
>> +
>> +  '#power-domain-cells':
>> +    const: 0
> Drop, not a power domain provider.
>

I may not have explained the purpose of this node clearly.

|qcom,dcp-power| is intentionally registered as a generic PM domain 
provider. The driver initializes a |generic_pm_domain| and registers it 
using |of_genpd_add_provider_simple()|. Its |power_on| callback sends an 
IPCC notification and waits for firmware acknowledgement.

The VirtIO-MMIO child references this power domain to ensure the 
notification is completed before accessing its registers. Since 
|#power-domain-cells = <0>| defines the provider's zero-cell specifier, 
I believe it should remain in both the binding and DT.

I'll update the binding description to make this clearer.


>> +
>> +  '#address-cells':
>> +    const: 2
>> +
>> +  '#size-cells':
>> +    const: 2
>> +
>> +  ranges: true
>> +
>> +  mboxes:
>> +    maxItems: 1
>> +
>> +  mbox-names:
>> +    const: dcp-power-tx
> Drop
>
>> +
>> +  interrupts-extended:
>  From where did you take such code?
>
>> +    maxItems: 1
>> +    description: IPCC interrupt used for power-notification acknowledgements.
>> +
>> +  interrupt-names:
>> +    const: dcp-power-rx
> Drop
>
>> +
>> +patternProperties:
>> +  '^virtio@[0-9a-f]+$':
> Best regards,
> Krzysztof
