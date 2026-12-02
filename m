Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210693;
	b=Oy33XODeBNiHBykXx21eX/Vu2AzqHA6qImCEZTm525NzT8D2VFWKnlos+nNa3Nr626Hb
	 TTqPEQ4iAI6YJ1m1tqANjplUj1/UX3lAP7ZBN208deX8L8jJd6HywwJVoC5uepCLNJ2TO
	 Oy8DjwJfVhwDl0b2AK1Y75nirF4k6K4+gJ+XZMtF7uR3H6BTFXbdYT0/gNCAU1MinWn3O
	 WqlapKSJ/xO7SREuAvEGV+tWQReQaHNN75wNj8ZZGUb4mpo0JCBXX4ezWjKWm7M1XmiFh
	 rFXAEdFlS1YwA6qY6+ywcpAnrjwc/y3xeXWHWTTyugG3Qub5ZzKkMu8XBrvMH3XUh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
	b=NsePDt0jDEQckd66+rksGHEe7vPJNZgG9yLA21i7y2rJOnAvfj25yS9SKjA5llM/ZX7A
	 iELpJZT7zL5VU4av4SMhWoqLxWPg+r/8T3W4SfhSk21a+yMzEa+2wtuOEzi0+ULL+AJj1
	 RdrZ/SOeF3USmKpx5i48PxfN6dlOo+8im7pHspMORHiG1BhvGPhI/sI8nR/DczzJzEIVc
	 T/CeDmtVahjInxvF2U55s3pUCj4g4yoKak6xsTJpEffZsNMC7pJocAwXISBLmk9McHjnr
	 JiWYlScGlmfgoRfUP9+4QkdGUuKrKqHKjY+SGVF7IMfhJPTXTF5q9gkLLQQPn8eRPuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Nzcl0aPe;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B95606A329
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B95606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Nzcl0aPe
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1519811e87.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210691; x=1796815491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=Nzcl0aPejFcetyfsHCBwufITEHhgRF0zl8FrsEymInjLM1PO2Octm/42XYPR5uOWND
         FpLUVO4+PeyAkZFosccoqxP93iyKtIy5l4O3eV7uOikCOacAYirkEXCAH0HAVzG9ozdn
         ie61JjTqPusozq/rirgC6bJKXtFxTIP2GDrJ5Fp2dltPmcaHr0lt9mEAm3S+TV43LwH0
         2rk9bYttSkgrBsNF0m5NqlzUiyh3TCXvfW6raj3xBmPfjUp7niWFG0j9jCjj8W/B5TaD
         DjI7SaWJFqcaGkNtFtxVEM2L7l4rLZ3wTH3QjGPTmyCebrOViJRNoF16eLaIDY6Q57Ad
         uVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210691; x=1796815491;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=1Z9Gu15ad1DaxozWF/r8MxQjyVrO+S6mTCy+RgP5oTedQogWmJtq92GVUx8hkWHVmm
         TblZp4kIdO+c72FNTkAQjM3FnVV5i5B+19OAs3dzO+ba6sIE2sfpYOR+lJDEQhoPA0ed
         NmQJUu1uSuji5k4qPueCGSKaegBzbOglniF1VM6ieMUus3hOf9OFlxZF/IiMdR6vthOt
         F57bCJKqUCqI0gCEGN1j2VyoY+1aOU6kAAaAubx48MlvI+LUvxsZ5AGa1d/LN99WEllj
         EmXK+/+f7fY44o7/z1UP6xqjZrPcQMlOIr5LlUrXrTcPfOM5iigFWcnF6lsSLRa8RC01
         BBxg==
X-Forwarded-Encrypted: i=1; AL+hErGyOUIiYvl4z+w0CYQE7nI/G+bjKOyF34bsLRqnq+GYdGLMxJXNEfZlE5VxirNBJfMzhrUQxpjd4q2A3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z//PF/RAYwNwf7cmCkZk9rJIGJeShmBBv5xj8p1wfJHwsmjVcbO
	EcC6UkGknZjsPJv7aivUGVU3PIembcliybHDmHXbOsnffGhymumx1fgdR517y7RPpow=
X-Gm-Gg: AZFdTZd8mqUsNAfeIAFXlL6uGBC6uWA0GV/VUUC6J2neWjjLSlglDN//cZmXhoBMAyd
	zcFm/d3ALBrpLwemq5jzYMyWLBXI1iquCbchRR+uwcjNaaFRjegLJjZQwqRBWxW9VEB+CcoaRzA
	eKISWGWTvSlE+yXHnP2+L7Rhz84/ag7NPsoSjJpnIkxvwvk6ReJGnEcRA/EPyfbienL3WqgGSx6
	6MWnDX+mbfDZOHUZH+37XB3FyPsGnReKYaUpFC0h3aD/lTSac6RzRgUvNZSyPrtOrKilVlGExbA
	kNgFC3M323ifMJaDpiKkeQlgALm/j37xnEzvYHEOaexiabxQkRtU4oqAJcgmfY53tSDaihAP6QN
	uHyoStrdHRvsytk+R/nfgmRmIrsLAuy2ASImYjqqki91tetchlHe6vTn27dMtqlJk+KhfEmc/ql
	k0bk7NR23bLTdya9429AOZWIf6ip3PUzMMo+LOuG5somCaDbABEGEFetTaZt0vU+aowrwQyoPyD
	xsjLJaJotgb9RiTFFtdkT61eDpSnWhMJElcjAw1KpzRyvjo068emsvHn0ZnChv+M5u/9MliphOB
	j46hL53TywebapdY+iEd3ZIhm999fan7OCF7SSDKhRtJND5yQRKObtM7CFmG/lGW8llLrXWS7y2
	sS0C1xl8pvf56Ykh3zIn7mNVgyiU=
X-Received: by 2002:a05:6512:65c9:20b0:5c3:17a6:7bb6 with SMTP id 2adb3069b0e04-5c317a67d6emr6805767e87.5.1796210690485;
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06d1efsm10026438e87.72.2026.12.02.03.24.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Message-ID: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
Date: Wed, 2 Dec 2026 13:24:49 +0200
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
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
> shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
> uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
> The overlay enables CAMSS, CSIPHY0 and CCI0.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>   .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++++++++++++
>   2 files changed, 88 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= apq8096sg-db820c.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= apq8096-ifc6640.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs.dtb
> +eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb eliza-evk-imx577-camera.dtbo
> +eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza-evk-imx577-camera.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc-imx577-camera.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs-imx577-camera.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-nothing-froggerpro.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> new file mode 100644
> index 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> @@ -0,0 +1,84 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy0_in_port {
> +	camss_csiphy0_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy0_out_ep>;
> +	};
> +};
> +
> +&cci0 {
> +	status = "okay";
> +};
> +
> +&cci0_i2c0 {
> +	#address-cells = <1>;
> +	#size-cells = <0>;
> +
> +	camera@1a {
> +		compatible = "sony,imx577";
> +		reg = <0x1a>;
> +
> +		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		dovdd-supply = <&vreg_l7b>;
> +
> +		port {
> +			imx577_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

For instance note the difference, here the 'data-lanes' property is
justified, because the sensor supports another option of 2-lane interface.

And even here it may be removed, if there is a match with a selected
"default" hardware configuration, though I didn't check the .yaml,
if it is the case or not.

> +				link-frequencies = /bits/ 64 <600000000>;
> +				remote-endpoint = <&csiphy0_in_ep>;
> +			};
> +		};
> +	};
> +};

-- 
Best wishes,
Vladimir
