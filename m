Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204080;
	b=GAbopo7+xFU8YKmjT5bF/8yk3SUeTMAnzbCDX7b9Ldojuy+SVtHW8YaDlwqHjcRgwh7o
	 Qt7bn09cZzl6sNEgZKNxTprwJobJObQSD3lOdZlHDdKreJpC9HDTVVZMnR5RuhseU/hkM
	 Eolfk5d4nm5gIiTtMt3DmGN1Oz9Fqhr4/YGqV1uBX7/UNtWC94pinxzUWeyhmm0fWZRjy
	 cOUx5TDXor0+LxZSXW20ptDza03qSmgOrRYr8fvOTdb6xEpLSp2M9QOTHWUHrLN2iQYZb
	 uJI5s2fjF3kK528LMW/rq8d4+6WrelXFWtvBncCxOXZbYvsxH4gf/ccfSVL9bYoNNog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KEsL9Le3A+qQU3h96df0lfgiRmAP8H/Qncw3pqVFsIg=;
	b=ne6V1DvP50QKZylCIn9DEA0Y6WuWE/hWb/K16+7aPTf/QvmZMhRhpctH4UO/IZx164Ip
	 CpvYwaUUzDfdjap28lkJxnl3CvsSGNnocxxA42sxarE5zZDVMlfv2VDzNsN2T5MFOyXtu
	 pdN9DVltIPQ90jeZmD8QeZlwO5CTs7O2eYRQWLcMdsZImPMviM/6lZ1uVGtHBt8XsWh+D
	 8+Uo2H/leNCG/37YFTCVw0ouL8zhjdYueqNUEZXyLhfzeQlmPT1u2nIxYz8np/I49ZPTm
	 f3rSv20l1ahAADQNHhJa57FP9bgwJz0ZyAChvD9h0HMiMe5Ws9NXi5TGXKQVHd7GrdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EsxHg5i1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sz4KziY4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB21606A32C
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB21606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EsxHg5i1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sz4KziY4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMXC3193314
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 09:34:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KEsL9Le3A+qQU3h96df0lfgiRmAP8H/Qncw3pqVFsIg=; b=EsxHg5i1I+0g+sGK
	zw2pybHlVTBdNKJRySIN0tTaa/b8JcGnP/ZsQU6/ZtQpcMq0VJ1EnJrK5CrTp2aV
	x5915GAdJQfG+/sS3tqpD6UWcLfl53ShBZCNUGiJKD4Vyu263U1eghLG2rTcvb1q
	DeadOUzOv2ECqlGKEyRYGzsK6oeA3eaHJ4nrY02oSy11t/Kejok28sIZawQq0fJX
	MHCdedWbI6z998bP2imPW9eUNntMe46VtwmYDRKo57wLq7Eyv55fiw+lImOCUrUC
	scczvt/64Y12jzP9gGe/N8v5j/JL0md/BlDT/AQMhtb9pmU19CcOGNDB8/zC2T4W
	vcTJsw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92vkp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 09:34:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so12877619a91.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 01:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204077; x=1796808877; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KEsL9Le3A+qQU3h96df0lfgiRmAP8H/Qncw3pqVFsIg=;
        b=Sz4KziY4YIq9FxDN/p4p+ITMSiNlDJdQ9oJbcRw7FX8DgEP6TvARWp/RA+QDjR89ew
         Z3ysgqHgx2Pi5F7tkumhy7XGNpBgBhc5nPSEk1rTXkxqGovLIumpu06MdvyP/KlhDKUA
         2Wo8kcKnH6WFOQbMkLOf1QLsHGWANhD8E4Nsfb0/wNXOGijFcdgFLJmrrhH4n4VoRpnz
         90iicnJJllAfj5P9VC2onOEIjqi9uJ4uyJU/NzaZxNXEvQco6mI4vUDWzZM+nKa7it6V
         o3nN9DGNCadaG0ToiVnH2FrsrqKPDj43r6MZ/I1bnkT8mHTBS1aAVbrmi0MA9Ad2yFp4
         SXZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204077; x=1796808877;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KEsL9Le3A+qQU3h96df0lfgiRmAP8H/Qncw3pqVFsIg=;
        b=XwqjFb2EuwD7D1/CWMlTSmt7aTxbpZ0Zuc5v4ofCHeIipchFiaY/vJkprVtnSQ0Qx0
         s6SDthlgwb7+FY1DykLrK7Dnk/m9aQy9WrBk3CFO6xEschmDoKFiA/54WeFufZD3pnxt
         /1W7k9Z80Q1lGbBQhIEdMsObZTMpdR3+39nkUJkwHkOUk9rj+IOod7MOGyv64MLNyoWV
         oZxmqhjMThHwf/wdA8MtMPdGDx9ZGKvbbquw7RkMTSwvf6/AMQkCcu+EbXWt9knMjAPY
         Q4NTBwSgFNElu/Ii5UXbjtZvrJtho1zQnYPPEdhnz2r3+/UKm3I/jovSRDeaP1Zeu8Zy
         BXnA==
X-Forwarded-Encrypted: i=1; AL+hErHM0JElzJo6kY0BX1hfokMhAgK4Ve2uFTls+TuPhH//mKComGSEp2trr2DRDimjlUbmnCekBQhf3QuOAA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0bjka4OMNKWaogSlBKMdtjwD67PF/sZqTVGPPKTnYtsbdzquS
	GkTVZtW5n0/TZqh6qeSNy1lJmHIBUzMuCrfrTva4kGj7dVtYv6Z/itS6vmJeXIm7thpxEVP7rUs
	GdRx55Ym/4+3Ow5rIOYGVTMGgW+GcDDCpxjpEPgI4d92Ji7RIaEWc2cdfDvMS0/aPhg==
X-Gm-Gg: AZFdTZdm/VYc8gpw3LqUKMnirbAEJpIuwHwIDuvGKeZqcw+wtLZv2gKUwblobzuJX7D
	bYnth2ScgeLiTtaKWZ1rkDSzdpyni0stKvLKsBA1r01OqAmJKUIyeH6QP9XlnOiWSjjNeV/9z+N
	dpKebY9mo5VYnpr9kZ2QvdLzSRZ3XfrH4dGG+hqwawEcBNsEAnk22QRfl6iuoXweL/VqNocx550
	CufhKD/HtZ1/VhBjISa1YiOR437Y49/stagFodhd/LNQgk25qEQojzlyFh/bgMstAbBC766T8hR
	GIVuzcOxbYtTMRYaQ8mBcXIJMkrCYBf6GDutDqGWZz4prgrkgoyf3OvX7VU5iz4FDKJUHdbO/73
	bDLeChg0n7w+E4ml9QQ9hH+aj/2fSH8VXq396TizcXrYsW/tuxaWQQbVjLW7nuUSd3KsCXhdJKZ
	Q4FTPjXw==
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b41c85306cmr41925568a91.1.1796204077226;
        Wed, 02 Dec 2026 01:34:37 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b41c85306cmr41925527a91.1.1796204076615;
        Wed, 02 Dec 2026 01:34:36 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b703530sm27926396a91.1.2026.12.02.01.34.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:34:36 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:04:25 +0530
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
Subject: Re: [PATCH 01/13] dt-bindings: display: msm: Add Qualcomm DCP
 bindings
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        "Michael S. Tsirkin" <mst@redhat.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com>
 <20261015-jshekhar-drm-msm-dcp-v1-v1-1-48aad0fe4f72@oss.qualcomm.com>
 <hprf3vrsveovq3hwcgjrfj6uhmlxlq5u5bx4lkbswgxe476qwz@pacalsdgrjx7>
 <ea81fcc1-c7e4-4b80-b65e-f483487bd1a1@oss.qualcomm.com>
 <f7926ef7-1edf-4d74-9758-2ee0c8a795bc@oss.qualcomm.com>
 <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
Content-Language: en-US
In-Reply-To: <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX4Q2U7D3f61mq
 T4dTUcdyao/GTAyBOHjvzeBMh+DDLpkGZn30hLYPqHeqSkdVTFGyRQhZSrSnFc3JPHzwHnxNTXv
 00dUFnYJKEGCebkUwJ0UKyZtSqGbprpS5mMN834CkU7IC0COFXKlOipwXJ2h5Arytd0DXc4G+K7
 gr0+ecehqbiV0ZeAkpgP3Tw6KBDweOsNBhY4c65FFT64USgAk9Xlau5N3JHPYONTNWQKJrOrgzB
 DxR2xEuk5h/5DNAljwqjXUmQVe/lVsAjg3krGX/ZlEp+9bgZYCNT6299I8bX7JlXMzsFxhjkYjG
 NdVvpBtgMN3bmAf4qq6DlW9smlxh1a2TE7nGRYcZkWrBkYiF+FviUNVhPj362PPDH3q/ASRgez6
 De+/rALo1YC3DbHHcx3s8vnyryR/FWRdYDZ0kG4iKQW48q29HKP/wP+oif7WH7u136/o1RCllAa
 LqEoK0wNIE4jpRytHyw==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fe62f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=nuahrcV-02s8C_Qr8rIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX2JTLV3yTiZ2O
 aKwDNMtBYsShj7rWy/qNBRKLp3Q7MSZMkTBOdcxkSmHzbQgzzkUiPbTLNwH4B14NHhpVng9/jG8
 3LSrm6OOnQQC4alnOq7S3QWtiV/BqtA=
X-Proofpoint-ORIG-GUID: 18A--VMH10-qsJw65MDkpRDJY5ZCzSrj
X-Proofpoint-GUID: 18A--VMH10-qsJw65MDkpRDJY5ZCzSrj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020037


On 22-10-2026 18:25, Dmitry Baryshkov wrote:
> On Wed, Oct 21, 2026 at 05:09:15PM +0530, Jayant Shekhar wrote:
>> On 21-10-2026 14:15, Jayant Shekhar wrote:
>>> On 15-10-2026 17:47, Dmitry Baryshkov wrote:
>>>> On Thu, Oct 15, 2026 at 01:08:21PM +0530, Jayant Shekhar wrote:
>>>>> DCP platforms place the display pipeline under firmware control,
>>>>> so Linux
>>>>> cannot discover display resources through direct register
>>>>> access. The DRM
>>>>> driver therefore needs device-tree descriptions of the firmware
>>>>> transport,
>>>>> display topology, IOMMU contexts, and panel connections.
>>>>>
>>>>> Add bindings for the Qualcomm DCP VirtIO display function,
>>>>> including the
>>>>> INTF graph and DSI host outputs. Document the framebuffer IOMMU
>>>>> context,
>>>>> IPCC power-notify mailbox and interrupts, firmware display
>>>>> topology, and
>>>>> firmware-visible IOVA window supplied by the parent VirtIO-MMIO
>>>>> transport.
>>>>>
>>>>> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>> Assisted-by: LLM
>>>>> ---
>>>>>    .../bindings/display/msm/qcom,dcp-dsi.yaml         |  75
>>>>> +++++++++++++
>>>>>    .../bindings/display/msm/qcom,dcp-virtio.yaml      | 113
>>>>> +++++++++++++++++++
>>>>>    .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 119
>>>>> +++++++++++++++++++++
>>>>>    3 files changed, 307 insertions(+)
>>>>>
>>>>> diff --git
>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>> new file mode 100644
>>>>> index 000000000000..f7178c66c09e
>>>>> --- /dev/null
>>>>> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
>>>>> @@ -0,0 +1,75 @@
>>>>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>>>>> +%YAML 1.2
>>>>> +---
>>>>> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-dsi.yaml#
>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>> +
>>>>> +title: Qualcomm DCP DSI host
>>>>> +
>>>>> +maintainers:
>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>> +
>>>>> +description: |
>>>>> +  A MIPI DSI host exposed by the Qualcomm DCP VirtIO device (see
>>>>> +  qcom,dcp.yaml). DCP is a firmware protocol shared across multiple
>>>>> +  Qualcomm SoCs, not specific to any one of them; Hawi is its first
>>>>> +  platform. The DSI host and its connection to a panel are described
>>>>> +  using the standard DSI controller and OF graph properties.
>>>>> +
>>>>> +allOf:
>>>>> +  - $ref: /schemas/display/dsi-controller.yaml#
>>>>> +
>>>>> +properties:
>>>>> +  reg:
>>>>> +    maxItems: 1
>>>>> +    description: Index of this DSI host among its siblings.
>>>>> +
>>>>> +  status: true
>>>>> +
>>>>> +  ports:
>>>>> +    $ref: /schemas/graph.yaml#/properties/ports
>>>>> +    description: |
>>>>> +      port@0: Input from the DCP virtio device's DPU INTF output port.
>>>>> +      port@1: Output to the attached panel.
>>>>> +    properties:
>>>>> +      port@0:
>>>>> +        $ref: /schemas/graph.yaml#/properties/port
>>>>> +      port@1:
>>>>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>>>>> +        unevaluatedProperties: false
>>>>> +        properties:
>>>>> +          endpoint:
>>>>> +            $ref: /schemas/media/video-interfaces.yaml#
>>>>> +            unevaluatedProperties: false
>>>> Why do we need OF graph here? Would it be enough to link one of the
>>>> ports of the root node with the panel's input?
>>>>
>>>>> +
>>>>> +required:
>>>>> +  - reg
>>>>> +  - ports
>>>>> +
>>>>> +unevaluatedProperties: false
>>>>> +
>>>>> +examples:
>>>>> +  - |
>>>>> +    dcp-subsystem {
>>>>> +        #address-cells = <1>;
>>>>> +        #size-cells = <0>;
>>>>> +
>>>>> +        dsi@0 {
>>>>> +            reg = <0>;
>>>>> +            #address-cells = <1>;
>>>>> +            #size-cells = <0>;
>>>>> +
>>>>> +            ports {
>>>>> +                #address-cells = <1>;
>>>>> +                #size-cells = <0>;
>>>>> +
>>>>> +                port@0 {
>>>>> +                    reg = <0>;
>>>>> +                    dcp_dsi0_in: endpoint {
>>>>> +                        remote-endpoint = <&dcp_intf1_out>;
>>>>> +                    };
>>>>> +                };
>>>>> +
>>>>> +            };
>>>>> +        };
>>>>> +    };
>>>>> diff --git
>>>>> a/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>> new file mode 100644
>>>>> index 000000000000..018694310dfb
>>>>> --- /dev/null
>>>>> +++
>>>>> b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
>>>>> @@ -0,0 +1,113 @@
>>>>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>>>>> +%YAML 1.2
>>>>> +---
>>>>> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-virtio.yaml#
>>>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>>>> +
>>>>> +title: Qualcomm DCP VirtIO host
>>>>> +
>>>>> +maintainers:
>>>>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>>>>> +
>>>>> +description: |
>>>>> +  Qualcomm's DCP VirtIO host provides the generic VirtIO-MMIO
>>>>> transport and
>>>>> +  the host-side IPCC channel used to wake the DCP firmware.
>>>>> +
>>>>> +properties:
>>>>> +  compatible:
>>>>> +    contains:
>>>>> +      const: qcom,dcp-virtio
>>>>> +
>>>>> +  reg:
>>>>> +    maxItems: 1
>>>>> +
>>>>> +  iommus:
>>>>> +    maxItems: 1
>>>>> +
>>>>> +  iommu-ranges:
>>>>> +    $ref: /schemas/types.yaml#/definitions/uint32-array
>>>>> +
>>>>> +  interrupts-extended:
>>>>> +    minItems: 2
>>>>> +
>>>>> +  interrupt-names:
>>>>> +    items:
>>>>> +      - const: virtio
>>>>> +      - const: dcp_power_notify_irq
>>>>> +
>>>>> +  dma-coherent: true
>>>>> +
>>>>> +  mboxes:
>>>>> +    maxItems: 1
>>>>> +
>>>>> +  mbox-names:
>>>>> +    const: dcp-power-tx
>>>>> +
>>>>> +  dcp-subsystem:
>>>>> +    $ref: qcom,dcp.yaml#
>>>>> +
>>>>> +required:
>>>>> +  - compatible
>>>>> +  - reg
>>>>> +  - interrupts-extended
>>>>> +  - interrupt-names
>>>>> +  - iommus
>>>>> +  - dcp-subsystem
>>>>> +
>>>>> +additionalProperties: false
>>>>> +
>>>>> +examples:
>>>>> +  - |
>>>>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>>>>> +    #include <dt-bindings/mailbox/qcom-ipcc.h>
>>>>> +
>>>>> +    virtio@9be8000 {
>>>>> +        compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>> Is it really compatible with virtio,mmio? Can it be handled completely
>>>> by virtio,mmio?
>>>
>>> There are two possible approaches:
>>>
>>> Option 1 — Use the standard VirtIO-MMIO parent (preferred)
>>>
>>> Keep the parent as:
>>>
>>> compatible = "virtio,mmio";
>>> reg = <...>;
>>> interrupts = <...>;
>>> iommus = <...>;
>>> iommu-ranges = <...>;
>>> dma-coherent;
>>>
>>> The generic virtio/mmio.yaml binding would be extended only to document
>>> the generic iommu-ranges property.
>>>
>>> The DCP-specific resources would be placed on the virtio,deviceXX child:
>>>
>>> dcp-subsystem {
>>>      compatible = "virtio,deviceXX";
>>>      iommus = <...>;
>>>      interrupts-extended = <&ipcc ...>;
>>>      mboxes = <&ipcc ...>;
>>>      mbox-names = "dcp-power-tx";
>>> };
>>>
>>> The parent uses the standard VirtIO-MMIO interrupts property. The child
>>> has one DCP-specific interrupt, so interrupt-names is unnecessary and
>>> the driver uses interrupt index 0.
>>>
>>> Option 2 — Add a Qualcomm-specific VirtIO-MMIO parent binding
>>>
>>> Keep a Qualcomm-specific compatible such as:
>>>
>>> compatible = "qcom,dcp-virtio", "virtio,mmio";
>>>
>>> and extend the parent binding to describe iommu-ranges, the additional
>>> IPCC interrupt, mailbox, and related DCP resources.
>>>
>>> However, this approach duplicates the generic VirtIO-MMIO binding and is
>>> only justified if the transport requires Qualcomm-specific handling.
>>> Since the DCP transport is handled completely by the standard
>>> VirtIO-MMIO driver.
>>>
>>> Which one do you prefer?
>>>
>>> I will be addressing other comments in v2.
>>>
>>>
>>> Thanks
>>>
>>> Jayant
>>>
>>>
>> I think Option 1 is not suitable because the IPCC power-notify sequence is
>> required before the first VirtIO-MMIO register access. The standard
>> VirtIO-MMIO driver would otherwise probe the DT node directly and access the
>> registers before Qualcomm-specific initialization is complete.
>>
>>    Would the following Qualcomm-specific transport approach be acceptable?
>>
>>    - qcom,dcp-virtio is the DT-compatible Qualcomm wrapper. It initializes
>> IPCC and sends the required power notification before creating a synthetic
>> virtio-mmio platform device.
>>    - The unchanged generic VirtIO-MMIO driver probes the synthetic child,
>> accesses the MMIO registers, creates the VirtIO queues, and registers the
>> VirtIO device.
>>    - The DCP VirtIO driver binds to the resulting VirtIO device through its
>> VirtIO device/vendor ID table and initializes HFI, firmware capabilities,
>> and DRM/KMS.
>>    - The virtio,deviceXX DT child is discovered by the VirtIO core and
>> describes the DCP-specific IOMMU context, DSI hosts, display graph, and
>> panels.
> Anyway, for the next iteration of the patches please be sure to CC
> VirtIO maintainers and virtio-related mailing lists.
>
>>    The flow is:
>>
>>    qcom,dcp-virtio
>>        → IPCC power-up
>>        → synthetic virtio-mmio device
>>        → generic VirtIO-MMIO driver
>>        → virtio,deviceXX DT child
>>        → DCP HFI/DRM driver
>>
>>    Since the Qualcomm wrapper creates and owns the synthetic VirtIO-MMIO
>> device, the parent node uses only:
>>
>>    compatible = "qcom,dcp-virtio";
>>
>>    It should not also advertise "virtio,mmio", because the generic driver
>> must not probe the parent directly before IPCC initialization.


Dmitry, what do you think about this. This way, we won't need a custom 
transport.

Do you see any issue?


dcp: dcp-power {

         compatible = "qcom,dcp-power";

         #power-domain-cells = <0>;

         #address-cells = <2>;

         #size-cells = <2>;

         ranges;

         mboxes = <&ipcc 13 5>;

         mbox-names = "dcp-power-tx";

         interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;

         interrupt-names = "dcp-power-rx";

         dcp_virtio: virtio@9be8000 {

             compatible = "virtio,mmio";

             reg = <0x0 0x09be8000 0x0 0x1000>;

             interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;

             power-domains = <&dcp>;

             iommus = <&apps_smmu 0x15a3 0x0>;

             iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;

             dma-coherent;

             display-subsystem {

                 compatible = "virtio,device34";

                 iommus = <&apps_smmu 0x400 0x2>;

                 #address-cells = <1>;

                 #size-cells = <0>;

                 ports {

                     #address-cells = <1>;

                     #size-cells = <0>;

                     port@1 {

                         reg = <1>;

                         dcp_intf1_out: endpoint {

                         };

                     };

                 };

                 interface@1 {

                     reg = <1>;

                     #address-cells = <1>;

                     #size-cells = <0>;

                     dcp_dsi0: dsi@0 {

                         reg = <0>;

                         #address-cells = <1>;

                         #size-cells = <0>;

                     };

                 };

             };

         };

     };




