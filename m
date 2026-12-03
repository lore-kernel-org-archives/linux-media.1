Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273716;
	b=m24lqz5y+J7Pvx+j1c5xlsP17G83pmjXEvT7XrhwBs20UbzRDB2W5/oLaHv398uQ5N/c
	 4MvVI4PIEwhEM1neD/vmNK6Uwlk3//T56te3XDMM31Ms6yeRLW0occLPnr90F+d48+SyC
	 QIhnl9VGRPgOOuqOJublCoj4RbCDUYbKumvzhriSMAtrkJyJHbRiVElEGx1TRb9ntoV60
	 WDV3JY8+yFZu3Kx7fWltMILPXSKc42ICHKcyLfHr+M7Qdb3JIx4DGdzXbgYlsIf9ziNUV
	 wLKvO1w7snUsT1iPcn8o6QZR4iwwOJ8l/4A04byqRbLpGl9ROQZNyH24v1juogprU4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=;
	b=lHKxLx5nGj+Lh3G2jnHPz0UUk7BQCtDmHSiahzYS2n9FyW7e7kjM0Y++ycYLem9i+4w1
	 o2niRBSZpNnlLtRJMcX6nEqFtv/eIJ4TNjtTfv+Td/q2/v2k6DXg4jSKJ8STxJPbbkAxk
	 M++75CWwuqn7jS2i+zi2nM1or3P40/6uLcXF4JmnvCsoRSw5oPipAs4uiW1Rb1F+Z7OAR
	 /WMvMc0P43mNf4vyW+dMM/8ALHb5w1uJHDP/8UMl4stoG1t+B42VNK9EhVWaPpnUQ91HV
	 RXhmt9eMREW+AN1SP115ou/9UVMYQvtG1ofg6A7FK5CLLJx3riiD2PHhSblpBRxsMcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckM2noae;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ihdmq/M9";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0197606A333
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 04:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0197606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckM2noae;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ihdmq/M9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3364nu2727173
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 04:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=; b=ckM2noaeMb8IO7kp
	RgpQTQfEijmHOapa2ssh1CzDx6IATvTvQ0bw89J9j9ppoCkqg/7d6qtva8iOYP4X
	dI5O6LUm3bJZ6j05XwY583Hnubms2hK9C/v4Oq/FibdSFIp1T7Z62ct3j/xFK6pT
	WbgC/O+aNXu1th13QlbohTO9Ni8FQExnazTl+K7JPiUaKHmRqBOf1qWElkTt42ra
	gKk24/brs6e7dAaPtIswL4i8kzZegO/OAb8uf8SSwxAj9VF6522JmN2YVR6uVosb
	VoqMPwa5euhkidGG9jX4fVnE3rbbrSY8BhR0DrUdDthnKr69PTKKDLF427DO3awQ
	wwRliA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyudqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 04:55:14 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so15178285eec.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 20:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796273714; x=1796878514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=;
        b=Ihdmq/M9HwMZ+bF/OIx6hsEZGy61/bEfHyWMlnMG470W1S+PIOVkiNuL/Xxt21R9l9
         +uhzgE1pH1q5BSZAjykKPiHLj4rK3Q5CHrU46yfGYPkZ/lTIRexhhJCNMlP5gmjTOL7i
         m+DptDioM040uM1pxPH/csmv9OwnrZw5BQ2XiN6IfWw4JokBYBTjJSiiiu9PTAbTc1hi
         DcTCoH3+moT55JG31IxxuvBVXmSIQ8pIM++AvHRrW6X3wBkJxYEOUMp4tTERoSEBBgOG
         aSQPCRMk/vDIiK1OsrlXyd1Hq5/bWj3Pvp7zEdMuL5sHQ74wEhvrxIkIEv7VQ9xoaQf3
         +eXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273714; x=1796878514;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zEy9C6Mx/0jBjYBhVjXTUuLEmUsEQwrObsXrhRBBpQ=;
        b=Rqvdu3HvcC+cakE21hj0M2lObBbMQNYgVXYk0QZ+sgy5jTi8Xm2vRNaMZZqkpJUZHF
         82tVQx6GqwyBT38Edj83l1bI7uNxL+f+eF2lAPJLDrYLnBmsTxhFmiw3nJBnIvVP4gxz
         sU9e9RGvJmk6yGVb3vUUbrijVr33gd/qwizQvQ44wNMiRy28b948FWrxcGZeDD4y1SjA
         YnaKn2hd5VEF6LBGl+kWwMBLtbYygS+HXnvN15noQox59J3ktcMluGBVaJITSbPbHrUE
         MH3d3tdfXKBeo9ebazNbEx+z4a7tY4MSZv4eqHviFb5VWJNfL4jEtiOybuFBJr8h48dG
         gCpw==
X-Forwarded-Encrypted: i=1; AL+hErFICmQ33+WadamlWfZUiD2dWv4erQFF3VCxmDPj0q0DIKI+vitPcAAm3RSS2YUgnIVuHs8N2SAHFGVT/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xqn4uug5EK5ZRN+d6IuzWXd/8pjsYkG2fYsZXUZA0QUaDyF98
	hsL2EiZb3g0pK4HajpxRtQmKiIRHfCEp/Z/4nt4CWs65GbcnYH8K2kGdfVNjooCyXfJEVArIce7
	mvypHW0jz3t91fikPC6MPLC9WU62su+0FfpH8SWi/AyyWZVhFA/pdMTS0G9BM89Qlaw==
X-Gm-Gg: AZFdTZcbMRv571KMc+rpeERHYR5qH5NRG4U3dMytyXSXCOF/kexn3BJ+19LHwmHFtML
	zoytPFXIbPKLKa8gprtqTovgvUuZ/mJQE3Uzd/oEG/GNSZNP9rOu4y3nmc11DI05gsUe1alTB2y
	mXDoT7hhdMVk52v0wgYoGMSrswuhkdu+jQXEHUvoh9j9GOP6AYIcpmJRklS9dEPXMzRvaTX767i
	Gyo1JOKvTHmUNdOl/WOcXytbrWBwg+TC39+LuX2BBrTa52sLu4prNnCWsWpzhDbB11By+x3eUqo
	TL0ND2xDijnzzqx1z+iKSbZqwS5y8Qy9IZzThBj7/4uuBPnsM03hqoWDeVM/UJ/Q0T0+flPCaz1
	zBMY9bPovXe8PiwJ3twK9PTq8VK8WzJqSQLWnJm1kCW0zu2BDBrfvBqz1KLVC67L0on+eHPhbIx
	Z1tged
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37780945eec.6.1796273713552;
        Wed, 02 Dec 2026 20:55:13 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id 5a478bee46e88-386241b6d72mr37780924eec.6.1796273712956;
        Wed, 02 Dec 2026 20:55:12 -0800 (PST)
Received: from [192.168.0.167] ([24.165.82.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm213596725eec.3.2026.12.02.20.55.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 20:55:12 -0800 (PST)
Message-ID: <5901d2a7-38e2-4259-9bad-3627ff8cd233@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:55:10 -0800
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
To: Bryan O'Donoghue <bod@kernel.org>,
        Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <reD4z74DxiR_o1xMByCWdneFnBFr-N29k9ZG84ngbmFWrh7ZrfWEARjQm2iEDkiKkQ60l52LHATMvO1EU0D1rw==@protonmail.internalid>
 <20261201210207.1049452-2-anusha.nandi@oss.qualcomm.com>
 <ae08e8df-29dd-44e7-8add-ce8684c7cd55@kernel.org>
Content-Language: en-US
From: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
In-Reply-To: <ae08e8df-29dd-44e7-8add-ce8684c7cd55@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 6r1ccmMJxmfFBiJ-Qaw7Z7uH9NqSrZwu
X-Proofpoint-ORIG-GUID: 6r1ccmMJxmfFBiJ-Qaw7Z7uH9NqSrZwu
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b10f632 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=DEjEkZBjyNSUHtkqXcrZmg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=8D0eaBQaRSSyeZIwN9MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXxZI3ztyXf9ZB
 uTQRezNc3tDRcPDJ962DCcsqrCCXX6pET5+gpQZPeeF2zeFJ6gzF14/N+MjYCUKtRIBJQit4nBn
 oXSU6qf0pAGloV6LNgeWDpW2LSM4BGo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXzSKv1kDGc/mM
 Si/ufX2+l/+04fg1j1m8nkXHD5BLmowS/VNgqqAzQC9xnDXHiMbR0d/n1slbfu0bK4N8LAwC/VK
 KofLPb9PSUiNGQ89zuxye7IUOXX+bipFLZjWu6PUk+Aeijgwp4hsk9vzLVd1kkNGxxP8IXSkfdR
 fIgCTEe9lI8F6ADqMI5B2A6teoE3zbpPm5kvSyYFkxlLYNtAL/lPfmtikcC4kpQN0rMDg24Z534
 Og3lYrbhBr9x1KhACey3T7MRErADzXCtzlK/UJzoDf5xheVESF2lisWKrZY7WFq5yXIA8Nm5745
 HHhwScWstpbOEl2zZ97eslNMKLGSEB+9Jn33APjDJ6pWmjSZXskbOXTvGlgWn/+9ngiaT1p54dQ
 JBJhV78tkYvl1Ive3C9V5NA3m7EC8vpJponjcErkk96YsL+NaD6I3n2phTzZ1F4t+g9V42CJ8AR
 DkR5lqcq4diBDxE792w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030019

Hi Bryan,

On 12/1/2026 8:49 PM, Bryan O'Donoghue wrote:
> On 01/12/2026 21:02, Anusha Arun Nandi wrote:
>> SA8775P, QCS8300 and SC7280 CSI2 PHYs are bit-for-bit identical in
>> devicetree shape (ports, bus-type, data-lanes, operating-points-v2,
>> clocks, single "top" power-domain, vdda-hs/vdda-lp supplies).
>>
>> Describe all three with a single qcom,csi2-phy.yaml and a compatible
>> oneOf, rather than one standalone schema per SoC. QCS8300 is further
>> required to be paired with a qcom,sa8775p-csi2-phy fallback
>> compatible. This lets the driver bind QCS8300 nodes via its
>> qcom,sa8775p-csi2-phy match entry rather than carrying a duplicate.
>>
>> qcom,x1e80100-csi2-phy.yaml is a separate PHY with a different shape
>> (3 clocks, 3 power-domains, different supply names, DPHY split-mode
>> support) and is left untouched, but port@0's DPHY split-mode
>> definition (two endpoints, lane-count constraint) is cloned into this
>> schema rather than dropped, since this PHY supports the same split
>> mode.
>
> Which is alot of cloning.
>
>> The supply names are vdda-hs/vdda-lp rather than the hardware's own
>> power-rail names, since those names aren't guaranteed to stay
>> consistent across future platforms using this binding.
>
> Shape appears twice here, I suspect a bit of LLMese needs tidying up.
>
> Leaving that aside you _could_ represent all of the different changes 
> you want in the existing PHY description.
>> Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
>> Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
>> Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
>> ---
>>   .../bindings/phy/qcom,csi2-phy.yaml           | 201 ++++++++++++++++++
>>   1 file changed, 201 insertions(+)
>>   create mode 100644 
>> Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
>
> Leading me to my second point why is this file now the core file with 
> the x1e/x2e file being the odd one out. You end up with _alot_ of 
> copy/paste
>
> By my count you're one clock, two power-domains and two different rail 
> names.
>
>> diff --git a/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml 
>> b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
>> new file mode 100644
>> index 000000000000..44791802a3ed
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/phy/qcom,csi2-phy.yaml
>> @@ -0,0 +1,201 @@
>> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
>> +# Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights 
>> reserved.
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/phy/qcom,csi2-phy.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm CSI2 PHY
>> +
>> +maintainers:
>> +  - Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
>> +
>> +description:
>> +  Qualcomm MIPI CSI2 D-PHY. Connects MIPI CSI2 sensors to Qualcomm's 
>> Camera
>> +  CSI Decoder.
>> +
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - enum:
>> +          - qcom,sa8775p-csi2-phy
>> +          - qcom,sc7280-csi2-phy
>> +      - items:
>> +          - enum:
>> +              - qcom,qcs8300-csi2-phy
>> +          - const: qcom,sa8775p-csi2-phy
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 2
>> +
>> +  clock-names:
>> +    items:
>> +      - const: core
>> +      - const: timer
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  operating-points-v2: true
>> +
>> +  opp-table:
>> +    type: object
>> +
>> +  power-domains:
>> +    items:
>> +      - description: Titan Top GDSC - Titan ISP Block, Global 
>> Distributed Switch Controller.
>> +
>> +  power-domain-names:
>> +    items:
>> +      - const: top
>
> I'm finding this a bit suspect. Up to v3 my submission was one power 
> domain, then we added MX/MMCX because the camcc lists those rails, 
> you're saying here your PHYs don't have those rails ?
>
> Odd, to be honest, doesn't sound right.
We will update in the next patch set.
>
>> +
>> +  vdda-hs-supply:
>> +    description: Phandle to PHY supply.
we will change the description to hs supply.
>> +
>> +  vdda-lp-supply:
>> +    description: Phandle to PLL supply.
Need to update PLL with lp supply.
>>
>
> But what is the justification for giving these names instead of 
> voltages ? If you name them by voltage what are those voltages.
>
> Ok, checked the inline CAMSS for this - sa8755p and qcs8300 are 
> vreg_l4a_0p88 and vreg_l1c_1p2, sc7280 is vreg_l10c_0p88 and 
> vreg_l6b_1p2 so these are two new names.
>
> Documentation/devicetree/bindings/media/qcom,qcs8300-camss.yaml:    
> vdda-phy-supply = <&vreg_l4a_0p88>;
> Documentation/devicetree/bindings/media/qcom,sa8775p-camss.yaml:    
> vdda-phy-supply = <&vreg_l4a_0p88>;
>
> Documentation/devicetree/bindings/media/qcom,sc7280-camss.yaml: 
> vdda-pll-supply = <&vreg_l6b_1p2>;
>
> So these are two new names, why ? We've established the PHY binding 
> names by voltage.

We need to bind the name with operational prospective of CSIPHY hw. 
"vdda-phy-supply" is actually powring up "hs domain" and 
"vdda-pll-supply" is powering up "lp domain".

Hence, we are changing the name with what they are actually powering 
up.  We are not enabling PHY or PLL with respective regulator, but 
rather we are enabling the

domains that is required for CSIPHY hardware to be functional and these 
names suggests that.

>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/$defs/port-base
>> +        description:
>> +          Sensor input. Always present. A single sensor is described 
>> by a
>> +          single endpoint with one to four data lanes, numbered 1-4. 
>> The
>> +          clock lane is position 0.
>> +
>> +          DPHY split mode, where two independent sensors share the 
>> PHY, is
>> +          described by two endpoints. endpoint@0 uses data lanes 1 
>> or 1-2,
>> +          clock lane position 0; endpoint@1 uses data lane 3, clock 
>> lane
>> +          position 4.
>> +
>> +        unevaluatedProperties: false
>> +
>> +        patternProperties:
>> +          "^endpoint(@[01])?$":
>> +            $ref: /schemas/media/video-interfaces.yaml#
>> +            unevaluatedProperties: false
>> +            properties:
>> +              bus-type:
>> +                enum:
>> +                  - 1 # MEDIA_BUS_TYPE_CSI2_CPHY
>> +                  - 4 # MEDIA_BUS_TYPE_CSI2_DPHY
>> +                default: 4
>> +
>> +              data-lanes:
>> +                minItems: 1
>> +                maxItems: 4
>> +                items:
>> +                  minimum: 1
>> +                  maximum: 4
>> +                description:
>> +                  Data lane positions following this endpoint's clock
>> +                  lane. Positions are a per-port logical numbering, not
>> +                  package pad or ball positions.
>> +
>> +            required:
>> +              - data-lanes
>> +              - remote-endpoint
>> +
>> +        allOf:
>> +          - if:
>> +              required:
>> +                - endpoint@1
>> +            then:
>> +              properties:
>> +                endpoint@0:
>> +                  properties:
>> +                    data-lanes:
>> +                      maxItems: 2
>> +                      items:
>> +                        maximum: 2
>> +                endpoint@1:
>> +                  properties:
>> +                    data-lanes:
>> +                      items:
>> +                        - const: 3
>> +              required:
>> +                - endpoint@0
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description: Output to the CAMSS CSID controller.
>> +
>> +    required:
>> +      - port@0
>> +      - port@1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - clock-names
>> +  - interrupts
>> +  - operating-points-v2
>> +  - power-domains
>> +  - power-domain-names
>> +  - vdda-hs-supply
>> +  - vdda-lp-supply
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/media/video-interfaces.h>
>> +
>> +    phy@ac9c000 {
>> +        compatible = "qcom,sa8775p-csi2-phy";
>> +        reg = <0x0ac9c000 0x2000>;
>> +
>> +        clocks = <&camcc CAM_CC_CSIPHY0_CLK>,
>> +                 <&camcc CAM_CC_CSI0PHYTIMER_CLK>;
>> +        clock-names = "core",
>> +                      "timer";
>> +
>> +        interrupts = <GIC_SPI 477 IRQ_TYPE_EDGE_RISING>;
>> +
>> +        operating-points-v2 = <&csiphy_opp_table>;
>> +
>> +        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
>> +        power-domain-names = "top";
>> +
>> +        vdda-hs-supply = <&vreg_l4a>;
>> +        vdda-lp-supply = <&vreg_l1c>;
>> +
>> +        ports {
>> +            #address-cells = <1>;
>> +            #size-cells = <0>;
>> +
>> +            port@0 {
>> +                reg = <0>;
>> +                csiphy0_in: endpoint {
>> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +                    data-lanes = <1 2 3 4>;
>> +                    remote-endpoint = <&sensor_out>;
>> +                };
>> +            };
>> +
>> +            port@1 {
>> +                reg = <1>;
>> +                csiphy0_out: endpoint {
>> +                    remote-endpoint = <&csid_in>;
>> +                };
>> +            };
>> +        };
>> +
>> +        csiphy_opp_table: opp-table {
>> +            compatible = "operating-points-v2";
>> +
>> +            opp-300000000 {
>> +                opp-hz = /bits/ 64 <300000000>;
>> +            };
>> +        };
>> +    };
>> -- 
>> 2.34.1
>
Best Regards,
Jigar
