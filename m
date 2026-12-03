Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265246;
	b=1EZg0cHiLV2+TFdmaUz2NH3kajT5/jPbQLeEzp0/AR3KjTaH+/1+cyd2ZXxtf17do6pg
	 m1YrwyyBfcUJK2KPEZDsGbbPJiVmv5Q9u3CdxxZ7/R6Vd7qBpKBfKhxw6Oq0mXBeXMIbu
	 k/JplIil1bmjFMYplkQ7ZVxvuvA50qHkx3ldnPPMUatd9OAbt1teTs6ebUpLz1FzGhJuY
	 TbyyIDad6yNyseDv6TjOyvqljF5Hi8XFKpYBVLXIQO+3eo3AvdUwTltZM4cGu7sg2GQSX
	 j3nVVtL9uDxOHdtdnndfySVd0+uQ9e4Kx83v/Hm+m974W5yoq+5f0Wr6QQ+BqIesqMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
	b=Nm0n82XK6HvOeVrHz4K+n65PHh/lB4Zljv89pFl4S84NA00gTc/KMbZ2V7/3jdZxc0AL
	 uCSAHYEWbFIQ1pRDOgntpYRO2VQZYYN4+FP0H6eqIMEXSC3MgKmxjDUU78kxjm6tt0voZ
	 Gn1HuPDTX2Y57+Oz1icRQPDCrWaAJX1EW+XFoyOm57JAcGLGlVoYeupGM1TIL4B179ASe
	 pPZ978i+AFsS5tkbP4IRyjI7vjJspxKVHT0m5R/bHnYSDLdDQ4IxOp3Cq9yoTW+EQF0IE
	 MS9awn4vOvIGBAAlWqiKY01t9bkQL7tXRnRYhzCgfH6kJGL6CAk0ZfPzYqmJiCDv3vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idCKCoqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8ixmGgE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FF7606A32F
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 02:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idCKCoqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8ixmGgE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B32KfBd4172658
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 02:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=; b=idCKCoqhZFLVSvmW
	o/0fvqa4UCmqWDAFuIuhZYngNUdLb7cLXH2v4bQGvprJ5G9Sx7OVZuvkozoT9cQw
	ntgThG7lCAhAVxJ31EOQqZlLd7Xu5C0T5Krs1DHJ6da4jRMZ8+LPVg9rjBAXR6tu
	W9WzJkXm9vSGHVMEl64DDXqqIwPKR2RMQDzR85cVkWQ/bdiA0w7dRz4FPVZmj81w
	cMgo8DHLnTQnzfHsnBXyyuQ2f5c/BVoBr7F7IurcFov8ECO1mncC1TiWSPcOxE35
	XXEdMZYATQoneP2eEziwKmvtph0BBNctECRrfxXyPfTtsZUyzKPBiaX1R+KuH9m+
	ewnYwg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdr1q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:34:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e2a69fd42so1879341cf.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 18:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796265243; x=1796870043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
        b=A8ixmGgE57NnwloXuYNQR7qg1yHTcWgMTnfbuApuIGP/Inn2PStlu/zMeTUUWfktfa
         JXcd0fXMdQ4OxYTK8f5T+54nDGqlD7MXDCXiPrlDqq1lyImVP61BDHWrCyo/M6UXHpVm
         d+LXlR7W8uoOEgcCk7UHGlWSZulMolqkxtE5Y9rDMMRNrit1q42kcEq0Ti5ZWo0HMSn5
         YowSNYlKWnZ0rs0/6E/Ap2L4QHw3UZacfpzF1njtSwec0p1kwhuF1tFzwPAZ6Acq5uuQ
         ozYRvdHnccaDC1QHKYFBbFSka4zdBbhu0NJ2ojMp5B7ui4rki9uL+tVTfj17mnnv64ZI
         0gNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265243; x=1796870043;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
        b=IyRxHpfHNrz8BBIZBZi4qoashLsAusd8bPPdV/FJinyldgECK12mbVz75RpRfY/lBR
         hfcnfnp4LQr/1hb9R34p170BFUibVoP2D96U54LQ1l93Pq7e1+c8V3vSGvvaNpGDX2Ec
         fQOAKte/vkXWLuHJNrXRaiKAeOie56xBHTomBJShGsaLEgqLDRNTaxgL6VVnxNwHjQ8o
         SgWqCufjtQZyMbNwrhfrhVjPxTvzeeg7lMsvCv1lQL9AbZBXlAg9cfYHVDiN6jAvnVI2
         ou2MXjHlSmEIuKJHvtYOzcSYRXD9lz7/IEqBdz65k9xs5BSnPE2qRK2KRK8DNxMR8a5g
         ZQgA==
X-Forwarded-Encrypted: i=1; AL+hErG8tM0gh6Xh8oD3lk90yt0AVf74buHUG4ah76K04IspVNFyQxxsgm2/oRGn0GsEjMTrKqVc3trT6RvlCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+fRb1F5ZG8+yqXYOZcYGABwS3BYAdw7PFZczaJEPfvP6UjX2pK
	jMmgocKKTRGF2Jd8fEgBA+LebIXVs8ko02mWwn6AJGjAr17mlLl2cB7XbCtKxve/ZIctQdB1cXh
	mz4ixQd4AbWjkL6pADex2R26QZCMHKV8iOPQfEsvYShQGciU/shvm/qeMbHASQcwUrQ==
X-Gm-Gg: AZFdTZeFFrGo68Jzv9lONY+/jxc9VImWk9H+fIuqWvhL0b9I9QDuw8YUvtrydisguEe
	pU3gt7Nf9akxjli1R3S/YkYFBzsnjiCRnlp2s+hYLrTaKCaiozYhGyNUv6pP8sCyXyqyqwsE0AM
	FMNUDQ3y2fQS4sL8d9aGnT1qPJLZNE+pJsB9fAXV5kRSL+/DQgvFCMUMeUndfC3jyv1AjmvFVRj
	fvHl8g8nBZRWGpaM+t/k8QKf7RqAZeOkKoprZwty0kBJtiSqp+qBENoUpWmvl2JSxF8vkKxloom
	kk+1TjPdpwZbL7ur3kDtYtySLeVQYFHSkn2ll+3YB33Kuet1tzOajhla0rWqoQM25riN1tT6CDH
	Adt4YzMkklTBDk8ctYIRWKMEquaK0p0lgZ1x6UceG3sIvxhf8kc4WSb9nyOiViX6PwTez29qVOu
	qUQgmJQ5LOFeXIH8gt7KBfB1eBlP4e6hOUOU0=
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr861711051cf.18.1796265243068;
        Wed, 02 Dec 2026 18:34:03 -0800 (PST)
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr861710701cf.18.1796265242595;
        Wed, 02 Dec 2026 18:34:02 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm345517221cf.27.2026.12.02.18.33.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 18:34:02 -0800 (PST)
Message-ID: <167d7377-a48e-4c57-a691-1d8877157b5b@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:33:52 +0800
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
Subject: Re: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add
 DT overlay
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
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
 <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ajXHcleCaE95XWy0KHER1WN-VrBoJPow
X-Proofpoint-GUID: ajXHcleCaE95XWy0KHER1WN-VrBoJPow
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b10d51b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=0nUv2WJllfG3Lt9oZs0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX/N8y3ASB2EAD
 X9kPFNrDadatbLdfc7mf6rlENPb5Q7DXYliD4dNICxIvKE6Rt2hSnh/Aqd0wQpICMZi//0lTbYp
 89G/aUIcZvMcRFz2RYsngQgyz5y7ESk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOCBTYWx0ZWRfX2PYUVTU5B9rg
 CFxKldbAjHOOwShaznymh9LiPys+NuQcD4Nh6Vk9TxiwyqfDx89km/N2Hg2p8SHC+f1nY2SXc10
 qAtu8a1p+/0RcTdSLylUbxZeBszowxJ2uI7PXgO4wYbh9NyTxnvvVCgFeJrdB+Nyh7HQh3ETWdx
 kMH6zW+w4rP3+drRhICr2TzsSBdk8vsAIFKEetm0lcEmZZrCsMqr/01kqJh0vOe0FGxmQfGIL7A
 dY7ysFbk/QS7yIVf1n4N6OUYBOFl2tqYmXHCWVakQGkWP/cS48IOEKSNE446HWbJWjKt7QrJ1Q2
 PbUfNGnYioQhpMSfkGyH2682JYz986SQpcpYHtvhdZLSJfZaQTZLpvWwf/jy6ZPHo/el9qdiIJb
 yNNMf6Ywn9A9rSZNwTv2/JdzFFmylKCK3llLjEjuvx4KHRRcwdr/402t6qMi6FcLoWnD/JZsuie
 rd4+5U55PFcRhW4thaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030008



On 12/2/2026 7:24 PM, Vladimir Zapolskiy wrote:
> On 12/2/26 11:59, Wenmeng Liu wrote:
>> Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
>> shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
>> uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
>> The overlay enables CAMSS, CSIPHY0 and CCI0.
>>
>> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>>   .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++ 
>> ++++++++++
>>   2 files changed, 88 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/ 
>> qcom/Makefile
>> index 
>> 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
>> --- a/arch/arm64/boot/dts/qcom/Makefile
>> +++ b/arch/arm64/boot/dts/qcom/Makefile
>> @@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)    += apq8096sg-db820c.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += apq8096-ifc6640.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-emmc.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-ufs.dtb
>> +eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb 
>> eliza-evk-imx577-camera.dtbo
>> +eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza- 
>> evk-imx577-camera.dtbo
>> +dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-emmc-imx577-camera.dtb
>> +dtb-$(CONFIG_ARCH_QCOM)    += eliza-cqs-evk-ufs-imx577-camera.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-mtp.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += eliza-nothing-froggerpro.dtb
>>   dtb-$(CONFIG_ARCH_QCOM)    += glymur-asus-ascent-qn10.dtb
>> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/ 
>> arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
>> new file mode 100644
>> index 
>> 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
>> @@ -0,0 +1,84 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/dts-v1/;
>> +/plugin/;
>> +
>> +#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
>> +#include <dt-bindings/gpio/gpio.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>> +
>> +&camss {
>> +    status = "okay";
>> +};
>> +
>> +&camss_csiphy0_in_port {
>> +    camss_csiphy0_in_ep: endpoint {
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&csiphy0_out_ep>;
>> +    };
>> +};
>> +
>> +&cci0 {
>> +    status = "okay";
>> +};
>> +
>> +&cci0_i2c0 {
>> +    #address-cells = <1>;
>> +    #size-cells = <0>;
>> +
>> +    camera@1a {
>> +        compatible = "sony,imx577";
>> +        reg = <0x1a>;
>> +
>> +        reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
>> +        pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
>> +        pinctrl-names = "default";
>> +
>> +        clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
>> +        assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
>> +        assigned-clock-rates = <24000000>;
>> +
>> +        dovdd-supply = <&vreg_l7b>;
>> +
>> +        port {
>> +            imx577_out_ep: endpoint {
>> +                data-lanes = <1 2 3 4>;
> 
> For instance note the difference, here the 'data-lanes' property is
> justified, because the sensor supports another option of 2-lane interface.
> 
> And even here it may be removed, if there is a match with a selected
> "default" hardware configuration, though I didn't check the .yaml,
> if it is the case or not.
> 

The IMX577 driver currently only supports 4 lanes and checks the DT lane 
configuration accordingly. Therefore, this is required.

Thanks,
Wenmeng

>> +                link-frequencies = /bits/ 64 <600000000>;
>> +                remote-endpoint = <&csiphy0_in_ep>;
>> +            };
>> +        };
>> +    };
>> +};
> 

