Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209658;
	b=lmfaz3tvm8MiSSsCvbuK36QEEhMWf1YH76h6Sb00kXncTzlarRkLE/3T508AIc2JN1FU
	 +IDfEogODutAUa8PnSu4t3JW+bw3SR/LdgfnN86OF0CE0ZnKE7KLKtEiSEj1hG+O9y00N
	 NTR8gpfQt71HGD7JCLXkYahWlEDmgxkLLY/+kM7MytzBvQhQVrTlZU30IXCrSd2qaT/6t
	 r8D6o1smWI0OYTFlPKZUPALhO58V8EuLWnH85lFxdvPuqlbaSrlBpvIVNJMCJaZvKDLX3
	 fdiU1vabeRcRKowaEAT59qK1Wk5tCCgyM68V9pnYLeQprwRmJRaPrQmzSZcbztsI48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
	b=H5apB4zwiKGefYe+c77ALfTrDUQeuVeI+4MYnrszR9f7IsgLGDg1kLOvy0DoxEizmbj+
	 waKXwxJm4lU4PozwYcJH8IpodgPwa9H4Kv8dNRVfXG550gK9Makr0Hl5tGjkEvJt4qSDL
	 SZ2Nv5upk//AOjpGHTvbAX036FeWaDc5JBHOK29mc6dgZcsrpbp/Rr5kSxXIesnhhvzui
	 WLNx+/+MOoGWk9QGegdDtgyooXpDlnGB3zkhqxz8Cvfe0KyYkMCOg7sEkWisRNx1NIJ7N
	 G5ocTx783IzXRkLxOAkUvJiqQHuEWLhkFClCmITQb2bLsHS1T8JSmQUox/L1ZjuN+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8225606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8225606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AmjhK459602
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 11:07:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=; b=oBx15SaWDdABfNZJ
	HO9sWzXk2nC0PQNGBzDpM1n0r0UWl4lkMHwRDeLdOCNcOoL1cAeOTRWfTBmi3He+
	Kht3WQGqOrIFg1enrXWkOM16P4JDLlaAEYwpkGlB5040dk0+ZAY+A0k+kv1rfhIG
	mwGy38KP49E/MS0D6VGCfZ+y9GLZC1+NGiSOZJoZsfLaoesAIF1U/TqyOFYHbrXN
	fYwCcF+is3/LoLBGC+7QNi30I9jOukPOVHYyEvLM2Fjp1Z/+zyJHeWqz38eLTvki
	zj98eNut0r8Uh/lMLY3QkYqhAxMZxjHh+GcB6mxyO1W5PeSQOVSHR0bhxqJ9weAJ
	FpaIuw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjr2hd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 11:07:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c950b47ffso205537681cf.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209656; x=1796814456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=Qu3KUzjAcMYc8Hlz8drwQa3/yzqO7gLFqiBXUC3Mk9+7Euij/6i/hjHdOr2Nye4PZ8
         MZKflZay+m9mr9eoQablqxeneTaksSkb2rDAb38PgmeMOBIpLFLEtTjEf2ItM+AgRNO3
         xsSDmbnjymEc2BKmnOxIkiL5C5HyVIKfOOYlKP55SxTI2fDMHHFWRXrl0IC44KaqDAti
         iQODDHcY0GpANNUjWUq38V9ytENx9S7yjHgpOfsQiYoEqZEFfweHTrXTqcyf3UPjc7De
         F0UT5YAuGhJhV+Pod9lpAkEsJeZmIPmcZYAfOmNGroSmvdv343j52tLYf6xkJPeUeaDp
         eyhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209656; x=1796814456;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=pFVDmEBywbKSyDOLhh6VdnhEty9yCOpWfbqRrWBh3Sge2De7nZkI4T3hbsX+VYHfuT
         UIc0BSe+EQxxzOZF95K3fH6ADxXNhD2spQ/d1pTiKphyUCRE5kUWEpgYTzhFevcCrlek
         +VC+j+dVNHtrAFaNboWERz1R0jR/zediENbRooxVNgWkdL3nP/RhsF6YVDPu+EnohYaG
         HZRooazCW+ac890A6OWqkO8iso3ihOjlpDZ8dJRgKyDzuy2QjD9PCuLDycJv3kuMEEXA
         2tH0eMViIazn4Yuqk7wSumNd/L5UWHpzPhDwPGI1FQRZ7jyA2lklYkWxJ3mWu5mYZJuc
         FfdQ==
X-Forwarded-Encrypted: i=1; AL+hErHHCLOvTeQuT7adZtOVCifVJjCjA5SXVTitd4mNxl6Q1oeO9vT29QJLxMjE4QoFqa5e6GpPgglJ7jR/SQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dhOFPaCQbBYFA8DKCTKaaXybfuPvnlePo3feCUhYfdJ/FvUyI
	fS/u1ikiWT+P/zQ0Oc9gRanPjCOmEPTd1HH3KGIODmsShMhQ+YklHzjrZ0GiFNcw5bRaheytJTz
	b4cuSkCeb2a543CmeQld9s8ItsPsEYKS3PSOr45VOQfjzjnLPSdnlOWJWgtzjpZtpNw==
X-Gm-Gg: AZFdTZdw1HMixTXHe8mjHmJC5oMzy1/5EC/fC0porBGlA7wGcY3JI0yeLDie5vRVPWw
	GhhmR2QmrKbeMxK5UA9qhx9F4vzk4P9djt7LehRS8cPm70+N39O2J56BztTvAu/3DfwtoBP4olS
	RDd18iXmb8yLkB83FIvKGtarHhBKaCaHrRB/sEkTxJkIvfPt59CDYYn/fN8hreBdYKeEQuPYgea
	/dUOfRq1HhVFMG1gYJGxdkHxOmBnsR0tAbb/nUut3aXj0Tz4oMuCMsQ2A+r035I7CYUBLBxjEi1
	VqpY705PhAq43DCFekDu+GjoaDeNxiLfiSVS9ui/gh0aeJNM6Rhqy+YLNtWJL0kdSHzDgPjBn84
	RrLvBdTnhvi2INvWdLPH87dD+k2fRSdViu4ZfF+5VUKTIZlmT6xAzWeuXQ/jhllIAnGoranG4O6
	WVjbNc7eEhwXG7+IdcZWJVT7Z53sz7wdPHLWJJ
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784257041cf.67.1796209655824;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784256571cf.67.1796209655330;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm342719056d6.45.2026.12.02.03.07.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:07:34 -0800 (PST)
Message-ID: <6b9d0449-102c-4373-81eb-68abc87122d1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:07:25 +0800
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
Subject: Re: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
 <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: SlfVIbC0UMoHjARMfD9-WJ0s0PrX0LZj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX8Jlq/lvUNsFA
 v+nqeVo+N1ztSqUvj10r4hLFc1hTpXT6zfJTchoyxNylqcBncO884DCoZ0h5nVL8jVObeFbMTQR
 1lncGIuWF4kHqD/4K3NHpAfLYzSN1FM=
X-Proofpoint-GUID: SlfVIbC0UMoHjARMfD9-WJ0s0PrX0LZj
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b0ffbf8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Gt2iTHt2idzIfhRJ4fgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXyAV2DWEUBPcs
 YWS9zVT3tcKyFGgBj9+MH7UL9Y9iiI1P3syY779E5jJjjX5kCi3UYq5K/foPA2jK+Ojchv1oIp/
 gG7MMpWtSzbYVDCIcQD+rYwjTRtgg7rLd9wUoUnnK0fWPvpgWcSTNtZMVjcNdaaDAx31WHEMoon
 yyaRGb1aVb+ln4dDstPAynBahUxbL2KtYobEadO3M3z6qbaeWqlrXvBj9IPK56Cro5+m5emITbk
 vT+PQx55b/Qt/3mPbNo34qzkXbDGYwL1FcT0cDedUHTBR36kT93O/8sAeM4XsFF4DpqMQvtXfht
 wcrrtdPiAvTD3VSXI97ah6DABC33NSl0QoOaNPGudKIKXHpZSU30ZF2z/iCP1kaTmf6q2TVoBxB
 Av6odTlZbDU8ygGqF0upYMkymmzUz7UZENFZZ3eWiUcq3BQLFFvJ6XGbRbR6vFNPnQX34kwk5gC
 4mT4Gp9O0KfI/TW6oZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

Hi Vladimir,

On 12/2/2026 6:56 PM, Vladimir Zapolskiy wrote:
> On 12/2/26 11:59, Wenmeng Liu wrote:
>> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
>> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
>> connects to CSIPHY3 over a 4-lane D-PHY link.
>>
>> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++ 
>> ++++++++++
>>   1 file changed, 71 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/ 
>> boot/dts/qcom/sm8750-qrd.dts
>> index 
>> 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> @@ -7,6 +7,7 @@
>>   #include <dt-bindings/gpio/gpio.h>
>>   #include <dt-bindings/leds/common.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>   #include "sm8750.dtsi"
>>   #include "pm8010.dtsi"
>> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>>       };
>>   };
>> +&camss {
>> +    status = "okay";
>> +};
>> +
>> +&camss_csiphy3_in_port {
>> +    camss_csiphy3_in_ep: endpoint {
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&csiphy3_out_ep>;
>> +    };
>> +};
>> +
>> +&cci1 {
>> +    status = "okay";
>> +};
>> +
>> +&cci1_i2c0 {
>> +    camera@56 {
>> +        compatible = "samsung,s5kjn1";
>> +        reg = <0x56>;
>> +
>> +        reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
>> +        pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
>> +        pinctrl-names = "default";
>> +
>> +        clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clock-rates = <24000000>;
>> +
>> +        vdda-supply = <&vreg_l4m_2p8>;
>> +        vddd-supply = <&vreg_l2m_1p056>;
>> +        vddio-supply = <&vreg_l5m_1p8>;
>> +
>> +        port {
>> +            s5kjn1_out_ep: endpoint {
>> +                data-lanes = <1 2 3 4>;
> 
> Drop 'data-lanes' property, the sensor does not support any other 
> configuration.
> 
I wanted to keep it for better extensibility, but for now, I think it's 
better to remove it. Will do it.

Thanks,
Wenmeng
>> +                link-frequencies = /bits/ 64 <700000000>;
>> +                remote-endpoint = <&csiphy3_in_ep>;
>> +            };
>> +        };
>> +    };
>> +};
>> +
>> +&csiphy3 {
>> +    vdda-0p9-supply = <&vreg_l1f_0p88>;
>> +    vdda-1p2-supply = <&vreg_l3g_1p2>;
>> +
>> +    status = "okay";
>> +};
>> +
>> +&csiphy3_in_port {
>> +    csiphy3_in_ep: endpoint {
>> +        bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&s5kjn1_out_ep>;
>> +    };
>> +};
>> +
>> +&csiphy3_out_port {
>> +    csiphy3_out_ep: endpoint {
>> +        remote-endpoint = <&camss_csiphy3_in_ep>;
>> +    };
>> +};
>> +
>>   &gpu {
>>       status = "okay";
>>   };
>> @@ -1081,6 +1145,13 @@ &tlmm {
>>       /* reserved for secure world */
>>       gpio-reserved-ranges = <36 4>, <74 1>;
>> +    cam3_reset_default: cam3-reset-default-state {
>> +        pins = "gpio109";
>> +        function = "gpio";
>> +        drive-strength = <2>;
>> +        bias-disable;
>> +    };
>> +
>>       sdc2_card_det_n: sd-card-det-n-state {
>>           pins = "gpio55";
>>           function = "gpio";
>>
> 

