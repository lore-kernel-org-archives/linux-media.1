Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209018;
	b=YEB6Lj1K8ymyHIHLhcLeb2YQy/kajfU7TgLS5LjcaWNTcAbmn1Lz3yRitza7KwW1JFj8
	 0+O+KsF88jmtnhJYP6A0K35zrHO9sKqXN0O7jJhadFU4+XkQX/HzghdxMqu6lZuVGXOcS
	 7VcS3hk68EMG72hSFBTPC9gFO5/qjdjU22xUDJgVNjF15sXtPi6krUUA/N4yHEm11v0Ow
	 Ig5qPJp8708zqKssCka/5L2IBR97G0DYvpx6Fm2mPehMAnA3k9/Phg9RyGQSi4UQP8Yof
	 5ghVuakivYV/9KN9Sw3ZvEagc3VLq/FTWSeukPBUhq8HqxbG+VP4tZH4GGEFBFYLQZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
	b=KwVJuGzbZB7tuIBBlckAasRoWbveZQN6gblme8Ei8JFwg/RE+xxc8mFRaRYL1HMN5YoM
	 5SRmcRAvmWYflePPJgEq2yPieiJKa2ETQRtbmZuzWmB9s1atHBLGS9vBx0aYYtNIIS3OP
	 QMHKOVxkkkd3zjW0jrR3/Hc7WsWETDFm9ndEMCzXrvf9G4WyZKLJi8wqcz/LRpHj6fbQN
	 eRmkbMbgTaXy1NZx8cvaMFxvhxiNxW3Umaf79ebyf7Z6ebckMoEARXAqljQNVj81evJZ4
	 y2inF18PJphoJEmM+8OkzUF2QzxYmqJO42fEzL62LZlqk9l94z/UfR7sfQdIVgfzhNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeNDdCX+;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F37B606A325
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F37B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeNDdCX+
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ab1bb9666aso9591701fa.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209015; x=1796813815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
        b=qeNDdCX+4DSiQSbTtbOlFjMxS+QTNk5jFyvahqoUqjzKwmnBS7TCsvOdwmUwAhdhfn
         H5DZvJOWWWWadfpf9D3cnwhjvZvz/hhQw9ql6lgY+jOz56BGIOnvqvc/vNoQykDtwwap
         FLYK37eikr8dgG+K36gsnyZ5WSsHt+l/1rsrj7tLt5xyiIZeQcL03L49CCEuei5bJnOF
         mkg4XneY4nk3mHWE2FOiSmoXcQrfP93hjRuleKFbIYOPQeFCnZt7LKXBfWY2Ez5kekwr
         LID+5RnJNfCXCrwqqB5Zsrm5QQgBnW1c8Jz0jZE4FkIEl4wLyL1l3fbINf2jPOFuRNBs
         rSdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209015; x=1796813815;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/ONLzxLqOA+G8XRo0ttoTODXFsuOM6iAdK3TAV6+4c=;
        b=HzgjDkhwx5CkA49dIpvGOJAINX69/UNoDwdyvIWCVddsShtPZqIotVZkAc1F6deHkZ
         Nz8uyr5dp6ffbWThxacVwuJJW9hLzf2onQjxx1MOfV/bKtvaJlOazbXx+RCjWvN3XDcD
         f/vwSINdu7wCxeQKI2Af0Al9eQeTtbYdMKba4GL8EbpysUUkRfoon7u7tKKfD29Z1n4O
         H5vwiLn9JXcsE18WosxwRMggiTnr8o27xtY1wSl9cWpnzteFh3qV9TWmOz7tLS79f9cz
         nQA4kaznenuUHQEGB40nnhe7Eo1424fyc1cFi3+ynpsVOUu9nEjdxAUQJRlwfkMlt+w3
         GYwQ==
X-Forwarded-Encrypted: i=1; AL+hErHxOWyPT2MNjU4as4rwfAVwDk+bBLZpppYm2DTVSRcwqKKeo0Pk0W/XaZjqxfoSasypGUmp9FtWikz3Gw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BhXZ2RK+inNm0dZ9F0d3+1Jh+UD0m/LJtfHlzQI9rTPMmHS/b
	pzyZNtZZ+kReekwI24cKArR3fl8AxTk54iyB9SXPBYCnPPoMBUDmWWpPzexmMeWHDqs=
X-Gm-Gg: AZFdTZfUKM7vK/sS8E43WxgA603cPkTv3gFRll8UB3b+iG6YseEfZpjqJnb6Woq+4ZP
	c5dNjopWL3ouR4Y43KIvJ3CD6ZDeMtXkABLDrzHBlRoVeRMjsL8+tnyZn0sLelIpxxkxUfrIEYB
	fW4GNzay/+O6v7njTWci59Wo8OkijVac5y7ob1IMwKJqJSemJgw12MKhr+8qxRvMgomxDUQI5Ka
	45QLzhuZJ0aC2Ah62q22qbUT4iYk0yHBIXEV/zs2J8DNgOph8+ukGoXVi/OUI9YsRTVUliEuiHH
	vmhFsyiG3BQOir7L41UFXS3XkItNy38msSH/CLLxNFiuznL3A8trG8HN4qN7zZeCotm3K2UFe3W
	2IO6iPe4m1ufas0tKX4r4FhHeoBCZS/3oCC4idQ+ke3O5T8FCpUbJrMldOKV+ldIyMUPg/D0tbV
	tdwJNJ+WR239ShyAqCIhNTyl8ey0sxoZcoNoTCq8sE/MEOhr9nPXanGcQ+yuBEToo5v2OXlw1Ii
	knoT0v2NS0u6gP7X4R0A3LCXeold9Wluf7W+rFf7XeWSpjOINYP44OwpHgGf5nI7WGOXTpLzxZ7
	UvxLO5OXYlsPBdCAvaMZ1kXWWIHVzeSsTCXfle5kXwSsbHdZ7+hR1wf5zmiumrkV5G59ZupC9BQ
	71QLpgVxuPL/gf3Sdd11z9UxkZCg=
X-Received: by 2002:a05:6512:1318:b0:5c0:465:3fc6 with SMTP id 2adb3069b0e04-5c1bc8601a5mr14023727e87.4.1796209015137;
        Wed, 02 Dec 2026 02:56:55 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8056f133sm96221291fa.38.2026.12.02.02.56.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:56:54 -0800 (PST)
Message-ID: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Date: Wed, 2 Dec 2026 12:56:53 +0200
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
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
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
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
> connects to CSIPHY3 over a 4-lane D-PHY link.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> index 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
> @@ -7,6 +7,7 @@
>   
>   #include <dt-bindings/gpio/gpio.h>
>   #include <dt-bindings/leds/common.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "sm8750.dtsi"
>   #include "pm8010.dtsi"
> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy3_in_port {
> +	camss_csiphy3_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy3_out_ep>;
> +	};
> +};
> +
> +&cci1 {
> +	status = "okay";
> +};
> +
> +&cci1_i2c0 {
> +	camera@56 {
> +		compatible = "samsung,s5kjn1";
> +		reg = <0x56>;
> +
> +		reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m_2p8>;
> +		vddd-supply = <&vreg_l2m_1p056>;
> +		vddio-supply = <&vreg_l5m_1p8>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

Drop 'data-lanes' property, the sensor does not support any other configuration.

> +				link-frequencies = /bits/ 64 <700000000>;
> +				remote-endpoint = <&csiphy3_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
> +&csiphy3 {
> +	vdda-0p9-supply = <&vreg_l1f_0p88>;
> +	vdda-1p2-supply = <&vreg_l3g_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy3_in_port {
> +	csiphy3_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&s5kjn1_out_ep>;
> +	};
> +};
> +
> +&csiphy3_out_port {
> +	csiphy3_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy3_in_ep>;
> +	};
> +};
> +
>   &gpu {
>   	status = "okay";
>   };
> @@ -1081,6 +1145,13 @@ &tlmm {
>   	/* reserved for secure world */
>   	gpio-reserved-ranges = <36 4>, <74 1>;
>   
> +	cam3_reset_default: cam3-reset-default-state {
> +		pins = "gpio109";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
>   	sdc2_card_det_n: sd-card-det-n-state {
>   		pins = "gpio55";
>   		function = "gpio";
> 

-- 
Best wishes,
Vladimir
