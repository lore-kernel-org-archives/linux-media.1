Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209366;
	b=BzNpTzvugXRIFGkpCmYjbhDgEfFdfVhNYxFOmBm4OM06uhBeUIDCik/1K1PFyqIboLHu
	 r/10FG2vrYRb1L1ihF+mbWl5Xf3ZUeS4pyzT73BO2ydRJrf4j2ZPiAOATux0KYk78Oozf
	 JxW06Jjh8y/7pdoP5lqHAMTo9N7i2Od7he0U+K/mqmetT3UMxAxFq1vzw31ac4vy4dZqA
	 c+rDX7mGpJLD2J5nnqF4lXfVoIeYgIjE6cq0Mczn5FK1yO1fKSsJ2tazi2BsKs9zqn2qb
	 sQxNMMBc3n2FTArY5CErai8fW065P8ZHst0OIiffCWb4SgMEOcn/zh/ZT0cVXTu+3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
	b=lg4tzlSfwRMKvme/1sXJWVGwkg8tgRXE7uIyGjuy+Si3mL+gyDsbVoAHWGTLiggaAmcI
	 Phkd0UbMi1UJNA9Wztkb5DJLLCo4Cb8Hm/gVxRg2QlRORgncyRVWFhw80dZPCu4ZIEskC
	 aT7bfyKdaX74b9r+55IBa2y3KjGgCG+zmPpr1RRmcm1oJucrB5bAQYhDUfIfD04EOfkMa
	 8Agxpb/wTDjv+4TOD0/FYYulCoYyDqFqkYXAUB8SPvOC2HvOawS1tOf9++RBBJq7VZt3R
	 x/l0EOMEiFimZTy5fvqnZrEqPcBwLeX4V4jGrI2b3mqz7vcewahvFUpr3cVToWTKrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275FA606A327
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275FA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c14b6ac47eso1372919e87.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209364; x=1796814164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=mShQlvNYinOK3DXfB/u5nTxtcyVUY+eDE80sEL7oo5f+3JeowuGwZqebN1+QxqlKP3
         RsMs69gp9F211+xazJElmqMsHILebYDBlLvGPNIhUFwn8UPe7azJkFM+MB1YY5TCajpz
         OXhzYlsWf4JKKNYQWbTiuPmKxtFynLkWTeFs/YX6HgUI21lXhsnSxyNhvUyMcFnMa62m
         rNALvSkE7ckKbQEytjtj/sxlPXYl5suy3/vGohxVrGzOJfImMH7blryo5qwS/4TvIvWl
         PKYS7iZQCpbnicfmgKMTZ/1XE0uDxGcSDhecF7S8MC/mfW6DW8qUEgeqam4Qle+c8zNZ
         SI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209364; x=1796814164;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=2JDxBXiCnMfKVpMCDOciTNHmBrg0jkkwfiAdJzqtK9E00+Ab7yWME+ReAmJyFt64A2
         0z7HlhYmPEsQ7u33pLtnZg3vN8/GOWtwhSkA546n8QZSKg7fPLWcVk5E2bpByKQ5UbzQ
         jWv/3Urinbu372T0bmp1e40z8zZc6qIL2HcpV2NSiy4DfF89Hnsw1FT/OLEDv1XMyUMp
         o2tRSMieAJVypMsOaSkZQNQYzKLrtV7YwAZ7cB/yiYQa8qBJ9F5U0YAIhmhT1eL64KWC
         igapAYMngnYKAllEioKRoX9JjB8bUp93urMTMUPWEuCT/XVcb13ngFHbtNVfMGZ+UCjO
         InuQ==
X-Forwarded-Encrypted: i=1; AL+hErFbFPV6WP0VL4Pp1RGgrSy8RXSUtoTQiPYANRhVAocMBDMO5q6DB3SosYUannghvQreI8UdiU5qbgTeFA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QwQW3dQefZrMu3fpJrCEEfR7Zb5gPHj5/Qp/TTzCyvO+R9UDv
	c5TAYfrkGyb+QOXAmuVK+/bJvL94izLcutheQyaOFW68MinqO+v91jFFfbkpEkHXU6c=
X-Gm-Gg: AZFdTZf3Xoa5w7uW/7LPZPgOjVh5f8pTjxAtlE7Jz/gCojUSIh4G4MSBbHyZQmFByEz
	/VPqlH/8Ocw8rAO4PAnpQahUt94dpS8iGDMmubWJ3FPno/48SLADT4YCDrcCuGA/j3nJlotrcGD
	7jJ1mMyxDKJjU+k8gZ3+pjxmLePcFfGk/vVyyxRZOJ7W4fvMFulTiQDWfBqxJdZdoqqLxQ6jt1O
	Qe3tbG9hF5AUTba8xY+R6xw3/tQeSJNDQtQvjCYCI27TJqYn5yFpYghf3FyC+KiZgzFnYDC08bQ
	P2/Ddk4K71tJ8cecfxETj3zg6z6FBh2P4I9uOtvwT+dVOmCI4SOPa+VxMN77aAhtdKfzEgqw9LI
	fivWPymEWyYGQt+jRqxk7mnD7/gJSjWMJyn7RY/8/L6iSBPB1tTe+9gST4Pd6dqj9RJrlUsEhtW
	timgYAQtbdin1j3qgXaZa0VGl65b1j/8xsj8UGKN52+OPrNt6YJAub+AxRMxJYK33IWC8rvf4Cx
	F1W1AxyE0M3LNHt/J04NnuG/X08YN0dIA7Be8ledl/+3on9CtYN6Z4/rrLBqiHT876Id0R0vWke
	goMI9kQOLq1nJiNlzAglo7B7cXSjJXq4HfFRCMHsFjleopS047xrCqH6p/vUsWM1Prp6mmelkju
	FIgAiuQ==
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id 2adb3069b0e04-5c1bc7c5ee5mr12051349e87.5.1796209364198;
        Wed, 02 Dec 2026 03:02:44 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd080528sm9539954e87.83.2026.12.02.03.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:02:43 -0800 (PST)
Message-ID: <3bfe318b-2222-4bae-8358-057565f06fb8@linaro.org>
Date: Wed, 2 Dec 2026 13:02:42 +0200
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
Subject: Re: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
 <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
> Eliza so camera sensor nodes can select the MCLK pin functions when
> enabled.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 186>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio65";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio66";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio67";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio68";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio69";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio70";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
