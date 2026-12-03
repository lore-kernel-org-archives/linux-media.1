Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316535;
	b=fGL1UUuqvH0yS6i+BwoD9DSLAeeFfcQPBWsFkEKRNjcFhMoA7cVU0L+5uQ6e4jJG5h8L
	 RzlTKmQdhr9q/niVi+JcSG0dei/0/lCKCSpGiBvX+qXrWHo186B6htrIPQ0oClukZxWGj
	 +Z0dzpIp0S4oPKX4sqqX5eMSHGzI/3AgLkgEZCEj50pDrU3dnxXDBTqsYIlltZFN5WS71
	 vvxAOuxeMwR1IJMm5aZHcqF89OdybcSDR3TBByGs8o3zDY7ebymO2csm2k6IRFIVAPv6Z
	 8Ms2QjzH58q5a8JeAIu1S2ar/vRnlJGDsPwk6Pg+Bwyjqf1Ur1XB7fvcNPsO/069Ntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
	b=QoXEjd+nnWbeL88bdecR+Kh5l7XwVEBk41kticGkoL8h49DIl5EsHSW1dab4uNdLqjw+
	 eZugxQkexuZ1PsJlS4twMF8zbXidqitp+kH1/DcEbwZX9i5jp8TMLvLzxHUPQjzgPB12Q
	 M4bXgr+RCIxv7qmQgBLmdRipjvhhuQBpuO7stnikZE+x2tbqL0eV48079OshfXGJRTBRf
	 Lzqh1zkkEXmalGYjWnnU2Tl4uQtW2z4dtP4XdBdyyr42Aj8XcRKoZPTKI6bmE5UA5NIGs
	 44peYv17+DDWTKdEJztGIad3uVKrqO5pOwbWHlKWdE809R31kY2tmtv+nLSfShGY3dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347DB606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZrfmO0A
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso43597f8f.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316533; x=1796921333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=AZrfmO0AfE57LKkIYbsbI+QJjUX/TAzSQHNtVnu33w9DHqFK04sEashTBZH5U4APUx
         Nc9jvBwhsk0fc3+GDBbmlDAlVIK8tEK7h5NVvZXn6ZQY/Z/5VVg6x9TIKgEbd3WPyPgN
         1yMaHs3rFX+h2FAp9+uODOjAXD/rCuGK0wpXR3SXJrIJbu7gifuXLJnkxf9fiLDp5aPE
         l7lU+uUy9VJsH5m8jpkB2q6Ad1cJb53O2Zt8/PDSNSFIS0lKPsUACDoQDkjxohO3srFb
         3UhsCAFOATRQoo7QiXChkDggyFdSh3k0GwzZRJeYRaRCBAuOzbH3EDgA+C22GrvmWO3r
         YNMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316533; x=1796921333;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaKJMW5czrtyNk+Y7DwUtKuLLjNKrhHtxlBQSUouk8I=;
        b=CqMH0XFZmMx9eHwMEeo/qGuWwqxDIzULrpQWjbHnmb92hMAFxDdnbk9KQlDHBwg4+e
         JAsA26UVY1/CRLqEl3vPoS362poFMPbJxqtSjlF5dV6he8eNAlyDcpE0u0Wu76U1uDiH
         vzSyC6vWVLr7VAh2TvO4VCLajFpcJV4ZKlEIzbq5sY3gw0FaeGc7Nel/ECYrjzmPlTy1
         ++C1Ee6CTMFAMkX39Wl0F7mUsfr/pW1o0C9VGKYz+OzVXSMDgCb5LeDLu+874oaDkmu0
         Fl5txp1IbqnLxq/g85jjXSjZhvtm7px5yvbgnS/98V1CKp5OrVNdfWVmVIf/H47Lx7oa
         S2ig==
X-Forwarded-Encrypted: i=1; AL+hErFCueNQDmzH6M3QXoWA1VkyDi3qFP7M+4vMk0QVmvXlT7NIjM2tIGc51jEggTcnFPoW8LStxDQrZxSA7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z98m4MShPsjdFSAjkZ2Bf4YMR1KUmq4wMb+flGf0NRhVDXfMkGJ
	FAhCLuutAVFg7OH7iZfZ5DfZJqUwGTWTWCMsJkSii8PJI7PrfFtb81Ts7NiMTyc7Q+A=
X-Gm-Gg: AZFdTZcrHhDVL/wr+X4JzLqQ1ZunNehanfWj4h5hTjApgyp1jTWB9lIa+ZJ09qCY7gy
	0hm2VFWBqHWy6RbxbVMlWIAq4Ejjw1ArUpoT0eO/u7YOJWf5khGHCipxpNYcF4HIl4kW4GGZPZH
	9c/a1Cu+tk5jryKJ1MVPCxX6ASINT8XLuvW0STVZqAVEW0D7XUiM+tS0Al9IGkRfXf6O5VoOqf+
	4me3wzINUUz9xA5JiTaZPwkf6Xm2/8X11JR8kThiAhshye5p+ezlww9HtgCwh3lmzK/Ur/lUO2L
	+p5/4xW5IGkYa502L+kVMiOsbkStXPtpj7cfph+K9nNwSyj5zWYskbVXIb/zzruNPGnWE/eloFn
	J/ChvcBl0UyHzU52bAD9Rpcreugk+Sf/+HpnEfBpa1BTVaXeou7+1n8NaOxY67ty7rTUhDDGJQY
	s3/xX07NtKiJp2r6goK6QQeMNUJUyXzslWacidD92ZQoLmHU+LrcsRM9u3ak64MDo0V+oHSn8f+
	+PCw4usV9d12BeA9PEgf1DC1sfgHakFJBr2ezDy/F67xxUdTX9bKDiQz90JKrqjzHoATZz2/Fdk
	ZCjO0KtMUwzjqPvrlVXZmrukgLKK7HGsmJy6knMj
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr84186516f8f.4.1796316532677;
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm192315f8f.22.2026.12.03.08.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:48:52 -0800 (PST)
Message-ID: <cb5bd749-ddef-4939-ba72-99fb2d438223@linaro.org>
Date: Thu, 3 Dec 2026 16:48:51 +0000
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
Subject: Re: [PATCH v5 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
> The binding documented CSIPHY4 as port@3 because the initial driver data
> reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.
> 
> Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
> port@3 with port@2 for the third CSI2 PHY connection. The matching
> Glymur driver data maps port@2 to hardware PHY id 4.
> 
> Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> index a0b77edc212319fad69113f3d55ca24f184d4b23..18a38fc4f9025f6b927780f55ed4fab194091c02 100644
> --- a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
> @@ -109,7 +109,7 @@ properties:
>         CSI input ports.
>   
>       patternProperties:
> -      "^port@[0-3]$":
> +      "^port@[0-2]$":
>           $ref: /schemas/graph.yaml#/$defs/port-base
>           unevaluatedProperties: false
>   
> @@ -288,8 +288,8 @@ examples:
>                       };
>                   };
>   
> -                port@3 {
> -                    reg = <3>;
> +                port@2 {
> +                    reg = <2>;
>                       camss_csiphy4_ep: endpoint {
>                           data-lanes = <1 2 3 4>;
>                           remote-endpoint = <&csiphy4_out>;
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
