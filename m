Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199399;
	b=vnJpl9zZK+Sx/GlfTvPQK+eKpbrWLHZ7+vcfMA+2ARTEJoaRkbIakNuBdnbHBIeRLPnO
	 xfFeBw+UHjIrOLstTDv7KweI1cmdk8DEJoZZZzn5v0y1VN+PHlAzvsuSou5DNLV9UDT7R
	 7ERdci2qWBli4Z/SjlhHZ3TO1pybovHRgcrVkPjYqHdv9jOt+tRdFoozYNv+cscFNVhF2
	 e4vgU5XQkifR6UJBh45fly000puzN+OMZGLF9w5/c8p7AyghEU5J1TOaErs7pwTeDRlKP
	 0kWSQQ0/cTlOq3bZlsVoZsPiHwTRAUcnlAGtTZbzShmw8rPBDsWYZrZO2FFAzejLj0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LfJD0oajEDAnJh5soyjRRMd6pPloYI0Cze7imPmxpqk=;
	b=hRo7y7Vcn9ICW2OEvyaV6YIaEAyhongFKOs91RyHpTs95HwZBSJGFJMuIosonKwMz3w8
	 HAUuS1XFPOpF3ugckpg5+iXZhRE5np81FuMMPBWl7g/U8gzRQpbxKBUZ0lfQL6jDamsBw
	 Yd3ZIb4r72NhP8ROcLd6z4/qwr77lxH5CxAy6s1h4dtk049QjzXnYghmlGUeL9PL/iiTO
	 rtCQtlgNdmI9XsmXUVVhOGXOV9XGOMuDH7T9dhF9N5H/3GsxJObdLG9j9GPtpfn7CLMav
	 u2XCMbuLwDn+mqqp82SOGu9J6fVu2f6zAfA03PDvvtizK0UpE+DJueFESVAGRWjMlSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oZZIx0S/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X+AFl/1D";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DA6606A32E
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 08:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DA6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZZIx0S/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X+AFl/1D
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8713684733
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 08:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LfJD0oajEDAnJh5soyjRRMd6pPloYI0Cze7imPmxpqk=; b=oZZIx0S//4pkvtSd
	ioPWw5zZrDtgAoWtpAtLsLfb5VgTHxvR67RQEtV93IZmsg7AYznm9zjHY6xVOmx/
	/MhdzVe4eN+Sfs7RbNtPm/WusLyyvO4ab379voqKl2SKtv8n9MuG+T9bAn77spPl
	lNF5n7lBhoeumB23HLD8fBzMvpEUe1n2YfYgsmeP4KFvJnorSiz89NejoZB/Nbfg
	mrvsERszbfefCBbPzBGxZirykNFCnk1D08n/ykG7WU107jRJOGemL/RbfPmrD0Yj
	c2bocLZQgUKkIYgaJFjbm0W/ExCvmPV5cyia+XNXjefQ/ThwZuYI/aGzQU7PpxUd
	MLISNw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1ahkh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 08:16:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso4774678a91.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 00:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199396; x=1796804196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfJD0oajEDAnJh5soyjRRMd6pPloYI0Cze7imPmxpqk=;
        b=X+AFl/1DJAHO+/g0zkkpHtCHt7d/M2N/NPIBI5MWXD7qTfXkbD5tLT3694Os5w0kYV
         IetHbLnw7loxNezz3FkozjBVaAsEgJmElphc1C8dK5vPI4vSaUUEhXlDP2auOEacLWdf
         6DWUA/VDd4LE/EY6GAHBbpQjisOE/UHYNJb9iNLtH5n+FYFqYRyCd9I0cR5SKXTN/Ohg
         sAgna6I5bgv9VtPEBfqyqAXqu+bkbqKdyzCYLJ8LZX/6+aKVGLGyda7GsgUz5eD6QVDX
         1WeERshv5uwHQ+V8AzsWw57Q4E1WcL+xgSg9LZbFo4m+eqMqqRPfG0roc7rYNYftoNMG
         i8fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199396; x=1796804196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfJD0oajEDAnJh5soyjRRMd6pPloYI0Cze7imPmxpqk=;
        b=ouFAH6Ac06uxLSMuEvVLgog0NhG8UPvCZ3kcIUlJH7RXEcZZsVjbY3Q91SZR3tK4uq
         sBOgUKq3it05Y01MkIWhxuFwDxO8VzKDQeBIeFHM7GAMhPmS5xSTcyhWTMOrSeiDF3Ro
         Ewz91D/XAXB3fXpA/YvntJ+yeJAXjm54im5kxVXREsQUtZLYnJX8Rw957TZSGwiU+zT5
         PB1sje2oTyD5vtynanyRMYR9Ax7f4R6QLUdQ8FwPQr4Cy8/5X1wBVegph2843CJXYmw2
         Dlq538nA5fJg8aHMokQzvoqz5hP1AIVxEZh4aI8AJMv5a7Iu8bwmiXHghHeMQxeNX2bM
         ra8Q==
X-Forwarded-Encrypted: i=1; AL+hErFMoJdPFLVkyNuM+2sw4RCj039y4G0Yd2YyI481GyoYABo4dRsq2zKGQk1aMFymaof7x3hG4e+WsDRCNA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oS2HqUTGA1UxSd/AqQnZ7fincrwlCVVZNAHovd9sJhEPjwow8
	GOxSHN1NShK+D5ouR1+k2sw7MTAxg50kjxfVhu3jggpNdMuS+S1qJUt44L7QKZcuPI4Y4o0xuGK
	TUJr5UMwqoI2+xQPPbTuiJDgfqRgpAdTAoeklTRob3gSZGkfxuuxyWu4pR86sOOOgdA==
X-Gm-Gg: AZFdTZeGVdsBoVfwnUXE4IQt1DQl8ji+YWnrv8DLV0eC5upXV/OODp+XiXPtr4cuoz6
	PYYCvBUOaVgOTNoizEQZvZ6TlqKTqJDFcIpfXDu3N4iPovl3gZL/59fdPP5fov5yGag3MB8SfWo
	zqiTTHNG0ecpX+Ytd06IfBmZvYTR5wTu+UZdiY1OoBZ99q8mlpriV7ht3BP3aPu8EQ21vBwQ1qY
	WNvtbMLiIm6f8xcbrpOCw6ikF82ZKRpyT4qBIS4COp2U/VmCdI3v3CJErTj5B/izIE8MLPL1pWU
	Q27kqvVq5w4OswF9D9mVuk4uRmHaigtfEIY5XQuzx5KYsfTC1GoCMPHS+HBcoj6DIgqZIR+4vSj
	H2iWktGVHCbaCT7gGPcajbk9ZHTw0cV3rKh4zgQGSPVOOUR2RiG98mvuj4igG7UMymv9o5uP+HH
	43
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39909836a91.24.1796199396030;
        Wed, 02 Dec 2026 00:16:36 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39909815a91.24.1796199395474;
        Wed, 02 Dec 2026 00:16:35 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm28243911a91.0.2026.12.02.00.16.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:16:34 -0800 (PST)
Message-ID: <33439a55-abad-4a5f-9f7b-2611794cefe4@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:46:28 +0530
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
Subject: Re: [PATCH v4 1/5] dt-bindings: phy: qcom: Add common qcom,csi2-phy
To: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>, tjose@qti.qualcomm.com,
        Suresh Vankadara <svankada@qti.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <20261201210207.1049452-2-anusha.nandi@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261201210207.1049452-2-anusha.nandi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: D_NGanV8sCGYg8hzu8wRWDdIu8tXCjX7
X-Proofpoint-ORIG-GUID: D_NGanV8sCGYg8hzu8wRWDdIu8tXCjX7
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fd3e5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jZuBzZoff2WVu5hqOnwA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX0JDEeFOB6LeG
 sqGeyIXNEtnZ/RG1cqaYYdrvH7WvrcQ4pEZ6FQrasQStJjB4HU2URvdsQi0r8SvqdH0q6RXwrqr
 VObJqbSyZMLiPvowhhxjqkT6zYeMarPdkhOFBkpJldkuYbYyC6NxiPHijNFdFWbfpncTi71Iirt
 NidZSU+lMC4v4Jrq/kgF2X0w9f2wQGrFIl8boJwa+2XPYkB6TXiYKiLyy6wvZqYTgsvSm9zvn+p
 K//mKt3fBgMVW7ra7eSUFu9E0CHYxh68nznA2l8LgagJtiOrYtBSKc6pW/9ze9vzimqmDraGEYU
 YrYgCUpvwosOoEpshtJipwdUkeFyTKWyZsjGf9r9FxlP8jqm35TimNfcBWucpcwRR1G5QupVTkk
 3AavLhXCsI0t7Np+eAcNYCxuvWvqH+TX52vYTp9KK+I/Hup7OwgTteolaFz2pdzVqPFuVeNdjbv
 /nwPVr5LanWzjW3US9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXyUiU0JTRtSA2
 DxYTinoHpTz62s4EMeKYrh1d6uHhdVleLo/Eeoaul1zl5VB7J7n5+eP9OEpNXHsBBisNH4UYCQo
 F0I60PbwIXhfw3rTxTnWsdhnIkN64WA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



On 02-12-2026 02:32, Anusha Arun Nandi wrote:
> SA8775P, QCS8300 and SC7280 CSI2 PHYs are bit-for-bit identical in
> devicetree shape (ports, bus-type, data-lanes, operating-points-v2,
> clocks, single "top" power-domain, vdda-hs/vdda-lp supplies).
> 
> Describe all three with a single qcom,csi2-phy.yaml and a compatible
> oneOf, rather than one standalone schema per SoC. QCS8300 is further
> required to be paired with a qcom,sa8775p-csi2-phy fallback
> compatible. This lets the driver bind QCS8300 nodes via its 
> qcom,sa8775p-csi2-phy match entry rather than carrying a duplicate.
> 
> qcom,x1e80100-csi2-phy.yaml is a separate PHY with a different shape
> (3 clocks, 3 power-domains, different supply names, DPHY split-mode
> support) and is left untouched, but port@0's DPHY split-mode
> definition (two endpoints, lane-count constraint) is cloned into this
> schema rather than dropped, since this PHY supports the same split
> mode.
> 
> The supply names are vdda-hs/vdda-lp rather than the hardware's own
> power-rail names, since those names aren't guaranteed to stay
> consistent across future platforms using this binding.
> 
> Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
> Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
> Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
> ---
>  .../bindings/phy/qcom,csi2-phy.yaml           | 201 ++++++++++++++++++
>  1 file changed, 201 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
> 
> diff --git a/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
> new file mode 100644
> index 000000000000..44791802a3ed
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
> @@ -0,0 +1,201 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +# Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/qcom,csi2-phy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm CSI2 PHY
> +
> +maintainers:
> +  - Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
> +
> +description:
> +  Qualcomm MIPI CSI2 D-PHY. Connects MIPI CSI2 sensors to Qualcomm's Camera
> +  CSI Decoder.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - enum:
> +          - qcom,sa8775p-csi2-phy
> +          - qcom,sc7280-csi2-phy
> +      - items:
> +          - enum:
> +              - qcom,qcs8300-csi2-phy
> +          - const: qcom,sa8775p-csi2-phy
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 2
> +
> +  clock-names:
> +    items:
> +      - const: core
> +      - const: timer

We already discussed this in the CSI2 PHY v8 thread:

https://lore.kernel.org/all/1433c48a-5df4-40a7-80ab-348caea588cd@oss.qualcomm.com/

Since the PHY is modeled as an independently probed device, it cannot
rely on CAMSS to keep the top/register bus path enabled. The AHB clock is
needed for register access/configuration, while the core/timer clocks are
for PHY operation and timing. So adding the AHB dependency is reasonable.

> +
> +  interrupts:
> +    maxItems: 1
> +
> +  operating-points-v2: true
> +
> +  opp-table:
> +    type: object
> +
> +  power-domains:
> +    items:
> +      - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
> +
> +  power-domain-names:
> +    items:
> +      - const: top
> +

I checked: Lemans has both MXC and MMCX rails.

> +  vdda-hs-supply:
> +    description: Phandle to PHY supply.
> +
> +  vdda-lp-supply:
> +    description: Phandle to PLL supply.

...

-- 
Regards,
Nihal Kumar Gupta

