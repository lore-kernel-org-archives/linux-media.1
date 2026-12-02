Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209277;
	b=Hrj6FXjB5B0tn5n0q4Pv/H5iiO/xmOWcugj1P5evN4DfNQaOXeDdVALhA9y6PnSebO/d
	 1BoFvecP/6nC05k9GbunEHjJ3xOGO0P0b5KKVmUZ0S6CSCD/b7umEnAYHNb4KZr20q26b
	 sHiyxbhxmyNG7OwTVOCR9K27y26GMVqNuZxdUVgaa9yqPwG385vUbQSG96MRAQ056Cmie
	 X9mM3P4HFkhL6h+KoxivRkAGjYDEj2ODJaV0kwme0k1++8rImFD7pWESdb5LfHGffHn0m
	 GcopSS4bG62Rcv9ps8x8uZ3yeBrWUD67wB7G7kTgxMWp5T1T4Q5t6ScdSwJjdDu+Dbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
	b=r87y7PkLF1LsOQbmw+MRc0UCMR5ex4x5GzgdnmEs6sU/QTA4WIr7ft2R6HykaEajbfQ1
	 ltM5wDQ/YjlCWEGZyDBn2PiUt0PoW69mSVfFbMTnzaq9tEeamlM4cMQswBb7Ob4l0Lgds
	 9O9gJg6A4fP9SCpz4QN3sdN52sPZzWv9HswkgDJVWRs37orNzGw+IiZ3gQL5T4GNyDs/t
	 m6RbD+OvBpnS3X9Q2xnDTNxVjlAmkXOgmXQJGClWo/7s9LkR9AEICwsUzfVphmWhfu660
	 aiul5DCcLxr5VKD45BpOJ6oCJ0ZG3PgOUayfIZVJIgig99iLHaM+XjgLyro0oGKBXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="s+1bgj/Y";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6AD606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E6AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s+1bgj/Y
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c335ff4666so579812e87.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209275; x=1796814075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=s+1bgj/YuhUeU5UfKYAcsVv8hFOcEy0lPclcHqTJKJPo4BxYTqHz/op24/75XSSet5
         wItOl68X2fGBt6biVEXxhDIZSwWSav4lCfX48Baw/m6HF+f8ePLFEETHbM3Gf+TtWOFj
         JesgS7waLqVKy8FzhfrxD2M12oNlZquB0RudZbbW11kEpPBix8inAn/29H1qnvViRInZ
         xcFaGLpRhBN9vwWrv69k9zQ03qOpAOkocM0U+9YhgGrxbuVHfv8S3dNRnOWKvUMtGy+F
         GRiHm1rlXyYYTbuK55LQ+A+61Vfw+wP1g2/HKzlOkyfIT29faCuFzJbYyfz6Qwp7RymI
         KYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209275; x=1796814075;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=vy96ZR0D1XOk10WRqnfy9Gg/swyeWsH48xIYCK+gIRHiPZxppB1k7nfnV6/aPK0JDP
         S9cIcZQc+ecXpCotUTQJm4gaoXmc1YLfOsiBp+m/454b7W19B0zec1r42IfYJMZO6A+C
         pxFTUbOm7OC7vTbmSVhad0do59ckzh1isQiM1dcrDg1Fki21CiSFi1y31+352jBaGJK1
         +PvXD+yUp9rRAiTXogsimCXCgH7gbs1Br7zEfF20nMtJHthAXQHpdWfJuP8mAZnfn8/3
         +KVSkw07PdfXgoNdr/j6TLBIyjfHlBHxi9mmGRiQ33NFIYdxHLmrmp9ewb81HYzvhbko
         kuwg==
X-Forwarded-Encrypted: i=1; AL+hErHjq5D9oCqZWMCscs9BLLntx3+6rL0UZuC5F3o60aDCKJofswmaEDOddUUE/IsTwuzX8l79bY6q258l8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/dh/ApSkdcvU9Z2s78hFLVaAdyg+4SBQUjoITDDWL+co5fsz9k
	S0uypvi3z7/PipG59ficNBbv6SXnKfcCG7knQphfTHProyuGUZNNXw9Mcqq09NifFik=
X-Gm-Gg: AZFdTZdM4Pdq0R8bu+bh3b5ZRdsEZlQTZM90uDus3rv58T3+lbdAIpcdzJwznx6yBOv
	dqsuPM5VE6VgQRAiarn4BBs0/WthdLXw66LEz5P/s16SN29K+4/LQZQ3NYXLHQixMHUxd5aVJKl
	XnjtKKDcQEpx41SFV7PO6uSjfQ85tZVHAT6khM1RKeIt77q8hf8wEOmnHZXmk+Jd9awLqWHI3Yr
	eElKJJW4dHzAbbcTqavrlNc/HgDTOLST+Wz00Y1JYNENxqDslk9pF1Tjkd2xRfswWHPuEj2Vgyb
	Qj7iDN0LCCnbamF1HxlBqtsGApaTwbAhLLlDEAXtK3cdXNPyBcdc0/klHzPMYmHHtLbTvjar2u/
	iIrZrNEJAnU/TbGm19cfA6BL4CQJHlw3BxzR/VqTcVsPjiwaZvnOf6CxvL7EMiDmr3f2ScCQftX
	GGiq/09Bjr/3Ct2lOqeFw4XL89Mf8kh4+9llX5IAfvr4/3YGs9xTw+qWLwo1QkM0bWP9Xv3/yQd
	Ghyy288BkS7JAsTpvE4CHR71DftCjAqOL4M7KFSI9lEVB1NglOEFTvmgAHTr/8dEm/7O8zaEVwV
	uLFbzDCU/YoPQ6ABbS8hyVtvUyvG84c13S30UNdhlnlVo0WrH0qa7gRj0rAfR80CQLc+pZwH9uO
	x99lnyfQbIaA94PwL41Vry8TmQzDl
X-Received: by 2002:a05:6512:2514:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c1bc57989bmr14842979e87.0.1796209274517;
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm10027783e87.69.2026.12.02.03.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Message-ID: <a623c7d1-cd5e-4eec-9bbb-9752cc896e06@linaro.org>
Date: Wed, 2 Dec 2026 13:01:13 +0200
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
Subject: Re: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK
 pinctrl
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
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Define pinctrl definitions to enable camera master clocks on SM8750.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 216>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio89";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio90";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio91";
> +				function = "cam_aon_mclk2";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio92";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio93";
> +				function = "cam_aon_mclk4";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk5_default: cam-mclk5-default-state {
> +				pins = "gpio94";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk6_default: cam-mclk6-default-state {
> +				pins = "gpio95";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk7_default: cam-mclk7-default-state {
> +				pins = "gpio96";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio113";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
