Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210310;
	b=d2FQ6AfAF2SAYP0t7182Nzw3qjEB//1SMPU1wJTThDEtZaRZt58Wc1RiE33gYbMiF4jl
	 cHBqU3jT9TSL2WmULJuyN8k4YGwAQvVA7ajFIbeDHTyb+OSXDFAZav2hOY8gOkSJJ89t5
	 /Zp2/vqwL1/kB3d1vlNZFFkikzux0Yhhc05cBa2TAZmPNLgI9G3xkhK8ta58DRO5zC4bx
	 GPeFhug8pheaPqcLRji4rtMJ1zEyTX3vvtYbUUga8aZk2c9UQwslhjUjK+sOQeDPxEWZK
	 xfTmMkOen+6SYhpJoovyFZoKGbBgR/5YZs+mUTNMIg2xx8PMaX6U/3Gn3OSYtZ7Oa/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
	b=I8Jl9wfP1W1XZoNu4Wj39mpohjJ6ZLqvlqfwxnxZ9o/Fbg0M6xtvEpR8ZLk1Sxf/+vk4
	 whoQvP27b5YyJfM1+KGZ8ggf+VgP6vXb2bBqlhNHsnUAjuYJBtOvnJGCjROUuo9MM1Dsj
	 dadjPrZfRdNmBLeYMJLCPdBH9CRUPs/bJMAQ+omvMWoVTWKsaGc7e/TSbcq3am8YTnY0q
	 0Gundf9egHXI2hr1ODarIdmqUICM5QHC7ggRn03fu5cwWxC5MiGjSQh4b9g8rV/seCS/p
	 igpmfluu9SaPXX5ngXSONaExBwRBkCLWkg+LVvZCorkKHSaLMGB8FxuWgylWNOJqlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Lsv14/L/";
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F328E606A329
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F328E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Lsv14/L/
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so833441e87.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210308; x=1796815108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=Lsv14/L/c86s76EIhEOB2CloKZFDQHQnfej3N+dLrTg7VQ4rXtpKa9eQWITk+k0QnB
         +ziBYSpzSTJoUOiKs90x6fMxdQytYJgz/kabXggrQdZdFPIZA/j0mx6wxvPygFc/CnsK
         wJ87O4NW7LFP7ibucxmNiTvtCGX+fplGbK3IOH7VFZdeSly1GFI7b/b2TwkQERlLkX+i
         2/n5tNxFxCiyijLLBVkzn7r3+8OQnu9tVlfLaWWTW170tql0MlN3DVyCMkfsfKP2RCau
         1C5MjNlBZ2a5eard8MglnClmtFXX80+MYJHJ8/2GAr9DgZ26Jbb+1gFr+Glg5tFEx4NL
         OsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210308; x=1796815108;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=RPjv/tMJJnm9ncrWjwoXAjmremOz+9li6KdkDsZDYWL8Ip+hwQ4C0ZKmgmxo8XYOe8
         y7FomvhscfZjaNRyGpKLaVFTT8qxvta+GUQk0j+qVClCk4mFc14y9m2+Pxzu4WJGGNrh
         oa+09Mp0yMq2rsH45ctFfz87e3a1+XwibQDUwx/MBbDFm7KvvsbHT99nW1kOUxVgfR5g
         BoHT209ca4hh8AQ/kDASf1JQnZUKqyggzb3/siFisZVmeEt3kImJLpeA+We5bwZR3zY0
         l0U6AtkerLB6szd93IdKXEljfdDu05PrO9DNQZJsDMN+qsIVXWNbd1VyQWGGDzLVksdn
         Y0sw==
X-Forwarded-Encrypted: i=1; AL+hErF/cVFvbRWFbWg50TTijegUpEEd9e2Y88HzIT7ld3UF3HiNKJWh1/wfyPsDLgJoLcu8Km+EoyqhaIYcmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XDBTHicmoIpnitOOE7L5GFfR4ohIb4P76/JwLD8Wd+aJ08tlg
	4NcbtPgvq2W842+KU+anlp7gevj+NreiE3wWKRafY8ZOgaTCWa+VWWvCwReJbJBg8Qs=
X-Gm-Gg: AZFdTZdzCwUPPDIwjNIMNcr+9a6JHt1kORq8kGOQkILNNWK7wJzPl2Xt/ORW39PDkAS
	cDmIZ55ODeRni2jOhxMYo3/Z/CqUZPmN5JTCMcc/DFMOcAp6qEzt/zbGR0MXPqXBJeTk+8/0Ut/
	aDjeLiK1SOanZhyUTQeG5IpZGXaQ/FuUyUQGOtl8btNSCSNLrOSNw0bbPzfMVYTzBW+hLrQSP55
	LzzKEf9Dy+mTG8qpfQQObyk3nHPvTAFA7kcEvN/8R0xbZ6Vmfhgbknm76LHghX+W2q2Wa3CzFqW
	b0fMKJm01kSSJOZs9bwot/AaU2T4BNWM4CKeW3EohW8FjCJ70Bvexkq8r+l6CuBA9hdcSCLuA6s
	UT99agc1Yc+dV4wNVgFNZWckAgAdnOQlYYhnaTEHzOl0ild5KPRUOG0Vr/PMwLIpzgtKkXqxfFH
	qEuip6Y2mXsP2paNvwGOD1j7Ln+jkY9iHAfZYc1uFCUzODAxwwroq6y7nP0uMwRPq1n+JeGQam2
	CpR0HVMe60Qd6Ns9G/rbOIEE4srILO4zdVYtdkvRKn/BHV69bZrKu/mnUy8mRa7aKfAeM3h/jqe
	FNZiQKyMFXdA881SwO2SYG+NUOC5ahIeBW18a7HUHNfiTedUGJoXoQXbTucE7ZmvA1gP4He/tBQ
	UNMIrvEk=
X-Received: by 2002:a05:6512:1151:b0:5c0:62:7fc3 with SMTP id 2adb3069b0e04-5c1bc7ceb5fmr16920843e87.5.1796210308110;
        Wed, 02 Dec 2026 03:18:28 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf33a96sm9868484e87.11.2026.12.02.03.18.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:18:27 -0800 (PST)
Message-ID: <da7b88c6-8102-487f-a5b7-8cb83f0995b9@linaro.org>
Date: Wed, 2 Dec 2026 13:18:26 +0200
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
Subject: Re: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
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
 <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
> bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
> at 24 MHz, is powered from the PM8010 regulators added in the previous
> patch and is reset through GPIO125.
> 
> Also enable CAMSS, CSIPHY2 and CCI1.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> @@ -6,6 +6,7 @@
>   /dts-v1/;
>   
>   #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "eliza.dtsi"
> @@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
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
> +		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m>;
> +		vddd-supply = <&vreg_l2m>;
> +		vddio-supply = <&vreg_l5n>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

The same thing about the sensor, 'data-lanes' property is fixed, which makes
its description redundant.

-- 
Best wishes,
Vladimir
