Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071535;
	b=zN95rz3H31CXLBvVrhfVlG7TtaYc/+OafXGTtFFzANk2N7ZMxBMykSWI1I9HpgqA8Tiv
	 A5ELCYpr3SEqwsGLr8kXNsyDOT8x769ViI1z/QZml0aW4qgYNVZzmtqptS2PyAIMe+ir+
	 E1SXFUz255DX4UBqSntYOye5PlbAV2s+ZqTG0y47/UWlDq1cSLCUBmo8RXsoRUhLkyF/G
	 idEIyMJxU7xYsT1whdk2/aLnH+PumL4Xcv6R0iFSYZSq6nD7ZlPzEB1a5pt1Ui7lfD9mQ
	 SeaYQ0Aa3NA/lDd3n/1Gwwb+5U9JER5eS4e9petWkk3B/IFFS5vRl+o1NtuBU1KXCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=;
	b=U+vLRs8ugAX26Eqk0SOU5eHgAAgt0ZSVhjq5IUA8yJO5rAa1KyIG5rf860aXFhoSMGVO
	 j0ZTnCgyzeVMKd8WQ4AbX0DVmIRMfGZJPELKOui4W4aCF5TEfxhcVOOAUfH20ka7HuuTv
	 SgkLzpFe2+sTwJ+JLMZiqNJ7jtnoyF6EJBM10epKOJ90Cu6PgEr5R9Z6WcV0EKWdfX9Df
	 etUu+LKRlK+XK6zEITraTxUj0DicLPFvNu0iKcQQlDXUDwS0Dl7MIkciGIIW1kpxWNJ9Y
	 EIyqLxGxDRdixEBOrBYQldpWhHyIQKJckel720Uw/C5uY+dtLkJRgxAPcmW88LVc/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyIXJOn4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H7k++/wj";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9076D606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 20:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9076D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nyIXJOn4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H7k++/wj
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQHD21826522
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 20:45:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=; b=nyIXJOn4ihuMe7NH
	3o61r/hg8ktLYxSYkCCHpsK7ahIAQXn9zlnL/CS5njvI7G1FZX4/Xw81vg+SBCJQ
	WYh9vm18eVIcO4ohUOtWnwo/UkylqsFR+d+th9EKyaWosF/p5wr6wajGlxJWt+bb
	DmgYqIURhyj2IfgU323JbUQdK7PAE8BgFOXIzlPbdbiBW44dJnOZSm7qjjua8o5J
	uz21ATrsj4mjzwgBIKNnDpEeM3C5EQdYFVLvd1arV+VEbQjtNBqzkX7N4dAPs2zb
	AF0ISJXAPPY24WcnRaJb/uvwTFrhIapln0iT7Tz8mIXHlq30Chddwx4jmRDmA5O2
	r4z1vw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3h4gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 20:45:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-339628f2bbaso873579eec.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796071532; x=1796676332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=;
        b=H7k++/wjfUL3cUSYgqi3IY96y/LRXPxaXjruQpJS8OhBlwoFRCELyIEBl4/esK3Z6G
         4Xg8DMCG7kRdZOTA3qspKwVCbqoyEKazLOsrmYBEUCHJZ3ZNykVdbgzyzRgnSIzA4S5b
         tVY2PzWL/OyW/9pi7HlN0VtFDBAzhAsOd+w635Fn+vZ/s/gxFxrCBIymlR/sBINGHjCL
         Ngv8aG8RLcM0GeTOZDDniL76Db2jJWqtxfYBDkUPNeHWW8kRcf1QIbwy5zSCLuIBcgQi
         13UzaTX7UDeHsgx84cSfxieV8W9grn9ZUS+zHZO7qoDiAJxommAZjQoNXVeHOqK252Sr
         R6Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071532; x=1796676332;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ok1ToZ+4P21y4hwchTJ/5w/E8eU9CwV3zLesHPnyZng=;
        b=iAhLNgH/lQXBC3rGJ6Eos3MsdITknv0M4CNRPyu8e3cmLuXIM1Iid7UPZNoLdFG+iJ
         TvD4fM4GEf/sf5BK3hQz/0aiV3s6sjQX9UcbA+qJJEKM5u/QJXXj4Dmk5jFCgQ+56eaQ
         7VPcn0GigvK38JG0eoZQJbSr6MoWpSTZFSAO3+TaT2tXWpqvR33lHLRvQCdrkKZwuwYN
         Qis/v1h7Cs3gN0ZgewVNjda9wKyp6L6cX/TxbnK+BtwO18RolTu06BD6y9/MdV/Qa0yA
         Bd4M/Pi0Wcw6aiK5KPbMRia6omNv4ctVYUWBwiOoLbWp/FgSldFgtgnqaICFEeMRxi9C
         KDjw==
X-Gm-Message-State: APuU4Z+K4Ps80kbZjgdBvO6eEMmNldn0RQqa98fnT8Q1MlbHJ5a50ZW6
	axTWdasbKCtB3eE50tymxHK0A8tzRg+TuA2f81FTDHx0vReoS9sct8s4U2kqi+U1fRM7fiGVxQv
	fpgg97xb5BsxygGdDK8eCDGiRC36OXlzMWluiM+JsMOUn3KZUHVcu1imXyZjflfF1bw==
X-Gm-Gg: AZFdTZeXORrrjQzm84NzLh7OUwU04fy4lX4RNx/j3gG/6rDMtthqetM7qT3AKBrNnT0
	+54hs4yjHSSOTnrL6oFwn/G8sK89X2L9YQoWsfpmVRhLIFI4/azw64ZaPtj3FjTMJpUM72yw3Ss
	Qz4iwTU4iG4XdHZ32xddlzBNB4KcB8sjlcNP9FoWKq/61YKA/TmQ7vD3pLAA/0z0F1U5YTe4prS
	bqwpSHYARpE6n2tK9VCgV1JGR/iqjV3NbEYwHGTF22dhiWuv8bJNXKtV8tPrn+4NXljBrtwJFHg
	vDTasp72OObasXbs8R6ivhN4fJr3TPnoLtfFZNWlpmGmk3xVqqSQmf7EWOIeYHcqb2zxuLqH/7L
	WN9a2ESAdvu8CIeavp7WIU+cloG4e/Ns9yFGIFabohxjjCXV7UjqANwpmeh2k8+lXfFtydKuNHv
	lM+Ha8Fb/vSn/h2s/ZN/WMrhFYoYmMuOQlVBA=
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr48388978c88.0.1796071532102;
        Mon, 30 Nov 2026 12:45:32 -0800 (PST)
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr48388910c88.0.1796071531319;
        Mon, 30 Nov 2026 12:45:31 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm75450972c88.4.2026.11.30.12.45.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:45:30 -0800 (PST)
Message-ID: <5903b9b7-1ff8-49ea-9434-38a1359b6abb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:45:29 -0800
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
Subject: Re: [PATCH v2 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-mahua_iris_enable-v2-0-b1a16b16afca@oss.qualcomm.com>
 <20261123-mahua_iris_enable-v2-1-b1a16b16afca@oss.qualcomm.com>
 <ef6b1405-8354-a6a6-2c5f-344449fd4492@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <ef6b1405-8354-a6a6-2c5f-344449fd4492@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 8tMkcfKBID-aFMk-xe1hjLbO9jBEV7z3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfXzSWYcPM5t6be
 XoP2v8jqITsZpLFxzTU6YW61n6jtsNAXOq77f3sUMm/nL4Os1pnFLPwJJxjF2and8sqw8v+onKO
 eAH9YQE4dkk9yDL/0p7qqX0620qkHPcgv4uWb9eEhrg9N96m5V1XAyAgiJnD2khhNR6i09mzPZM
 Bqw9v+viZKEENSfPAv9BS+ZKjwqiKyfOVNOm0aOdiwJSfzJEH0s+AgEpC+unNT/evaSzLHeHSw9
 wM+TUHEdMOFRp2BHGFsV7k1/+EHzFQlGTYMoIPlQ3BDgsNToCNy/YsW1RpT3yB060aDetKUcPum
 B7DCkrrn8/1NfoaSu8X7SF0dXUrZefOTvCgPVqibf35kT9B2CxSW85wj1HfU52tsOlOVaVDM39V
 ybA904iaGDQ6U1j9ugFrGZ9HqyMVvQNJGAk+04d69j31kNsOOvE4m4uZr9WKJNmTiH+n+5jZGEH
 UNB1pfdWUaLrMWXz6FQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MiBTYWx0ZWRfXzviORNt8P4+F
 ZoSm5HLVd1nPj4wLPa0NoJYCjYmj2S8NMjywmTSv11VlSfjUVgS1b5mW4DeU6K2TQAMz3ZnL+p1
 SGSRhJL8F3dYYEoyalceUZzBSjQYPXg=
X-Proofpoint-GUID: 8tMkcfKBID-aFMk-xe1hjLbO9jBEV7z3
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0de06d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=G49KJ_XMRW11ds8oWG8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300082


On 11/27/2026 2:36 AM, Vishnu Reddy wrote:
> On 11/24/2026 12:14 PM, Deepa Guthyappa Madivalara wrote:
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
>> +    type: object
>> +    properties:
>> +      iommus:
>> +        maxItems: 3
>> +
>> +  operating-points-v2: true
>> +  opp-table:
>> +    type: object
>> +
>> +  power-domains:
>> +    maxItems: 4
>> +
>> +  power-domain-names:
>> +    items:
>> +      - const: venus
>> +      - const: vcodec0
>> +      - const: mxc
>> +      - const: mmcx
>> +
>> +  resets:
>> +    maxItems: 4
>> +
>> +  reset-names:
>> +    items:
>> +      - const: core_bus
>> +      - const: vcodec0_bus
>> +      - const: core
>> +      - const: vcodec0_core
>> +
>> +required:
>> +  - clocks
>> +  - clock-names
>> +  - compatible
>> +  - dma-coherent
>> +  - interconnects
>> +  - interconnect-names
>> +  - power-domains
>> +  - power-domain-names
>> +  - resets
>> +  - reset-names
> clocks, clock-names and power-domain can be dropped from required list as
> this can be already present in required list in qcom,venus-common.yaml which
> this schema is $ref.
I would prefer to keep this for clarity and consistency with other bindings.
Let me know if this a must remove.
>> +
>> +allOf:
>> +  - $ref: qcom,venus-common.yaml#
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/power/qcom,rpmhpd.h>
>> +
>> +    video-codec@aa00000 {
>> +        compatible = "qcom,mahua-iris";
>> +        reg = <0x0aa00000 0xf0000>;
>> +
>> +        clocks = <&gcc_video_axi0c_clk>,
>> +                 <&videocc_mvs0c_clk>,
>> +                 <&videocc_mvs0_clk>,
>> +                 <&gcc_video_axi0_clk>,
>> +                 <&videocc_mvs0c_freerun_clk>,
>> +                 <&videocc_mvs0_freerun_clk>;
>> +        clock-names = "core_iface",
>> +                      "core",
>> +                      "vcodec0_core",
>> +                      "vcodec0_iface",
>> +                      "core_freerun",
>> +                      "vcodec0_core_freerun";
>> +
>> +        dma-coherent;
>> +
>> +        interconnects = <&hsc_noc_master_appss_proc &config_noc_slave_venus_cfg>,
>> +                        <&mmss_noc_master_video &mc_virt_slave_ebi1>;
>> +        interconnect-names = "cpu-cfg",
>> +                             "video-mem";
>> +
>> +        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
>> +
>> +        memory-region = <&video_mem>;
>> +
>> +        operating-points-v2 = <&iris_opp_table>;
>> +
>> +        power-domains = <&videocc_mvs0c_gdsc>,
>> +                        <&videocc_mvs0_gdsc>,
>> +                        <&rpmhpd RPMHPD_MXC>,
>> +                        <&rpmhpd RPMHPD_MMCX>;
>> +        power-domain-names = "venus",
>> +                             "vcodec0",
>> +                             "mxc",
>> +                             "mmcx";
>> +
>> +        resets = <&gcc_video_axi0c_clk_ares>,
>> +                 <&gcc_video_axi0_clk_ares>,
>> +                 <&videocc_mvs0c_freerun_clk_ares>,
>> +                 <&videocc_mvs0_freerun_clk_ares>;
>> +        reset-names = "core_bus",
>> +                      "vcodec0_bus",
>> +                      "core",
>> +                      "vcodec0_core";
>> +
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
>> +        dma-ranges = <0x0 0x0 0xffe00000>;
>> +
>> +        non-pixel {
>> +            iommus = <&apps_smmu 0x1940 0x0000>,
>> +                     <&apps_smmu 0x1944 0x0000>,
>> +                     <&apps_smmu 0x19e0 0x0000>;
>> +            iommu-ranges = <0x25800000 0xda600000>;
>> +        };
>> +
>> +        pixel {
>> +            iommus = <&apps_smmu 0x1943 0x0000>;
>> +        };
>> +
>> +        video-firmware {
>> +            iommus = <&apps_smmu 0x19e2 0x0000>;
>> +        };
>> +
>> +        iris_opp_table: opp-table {
>> +            compatible = "operating-points-v2";
>> +
>> +            opp-240000000 {
>> +                opp-hz = /bits/ 64 <240000000 360000000>;
>> +                required-opps = <&rpmhpd_opp_svs>,
>> +                                <&rpmhpd_opp_low_svs>;
>> +            };
>> +
>> +            opp-338000000 {
>> +                opp-hz = /bits/ 64 <338000000 507000000>;
>> +                required-opps = <&rpmhpd_opp_svs>,
>> +                                <&rpmhpd_opp_svs>;
>> +            };
>> +
>> +            opp-366000000 {
>> +                opp-hz = /bits/ 64 <366000000 549000000>;
>> +                required-opps = <&rpmhpd_opp_svs_l1>,
>> +                                <&rpmhpd_opp_svs_l1>;
>> +            };
>> +
>> +            opp-444000000 {
>> +                opp-hz = /bits/ 64 <444000000 666000000>;
>> +                required-opps = <&rpmhpd_opp_svs_l1>,
>> +                                <&rpmhpd_opp_nom>;
>> +            };
>> +
>> +            opp-533333334 {
>> +                opp-hz = /bits/ 64 <533333334 800000000>;
>> +                required-opps = <&rpmhpd_opp_svs_l1>,
>> +                                <&rpmhpd_opp_turbo>;
>> +            };
>> +
>> +            opp-655000000 {
>> +                opp-hz = /bits/ 64 <655000000 982000000>;
>> +                required-opps = <&rpmhpd_opp_nom>,
>> +                                <&rpmhpd_opp_turbo_l1>;
>> +            };
>> +        };
>> +    };
>>
