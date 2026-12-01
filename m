Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141730;
	b=OA2hpwm0/httbN4Sv906lupuppgd084KkHbwYn+7lRXYTiZWyCgJvoFGtNnKOBc4PoQy
	 wSIDRxkvF7LAB4oDrU2nLJn8dcK0zhoV6ixlbuj/eWGsJuQ24P9gBMsjDnMokCwK3RE3R
	 uVaqLZBpaOrGeO7/+Hz/y9RGmFUCooHLHW6WPu1rSvd+pR3lm22SPQEQwjCcwwsOEmx/U
	 q2XfFK93ICDtt1Z9Slc6uP2BVB67UsYy8+Kw0arIIP+vhWamfyU+Yj0VTFIy+WhNI3si/
	 ml3YpWgJkW2DXaUcaMwS2gO2hg9YQrlnlMHMftQeSYosEy8sJD4Ngu6EHacMzqMt3Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
	b=LmYdbcDmjjswLasMgFR1jJH2yaQ2ClJQk/siPV6SEyWRKeaV69eOryGOkzcZ3vEGQE8G
	 i4Kzn23ghokpDJ7XwNhc+3vyXDTj8TFYkz6mTg2sWnubBT48xMkpTaa42FXhlaIrPbTa4
	 5SJIzk+3RdBcs7lQ+veobLXtP/LfsBYKNY9OjasZQbvclZf+FHVKUdTH/hFGRLSIHaMy+
	 zlbyHTIuTVGoWhCusy+p5koORnihOhBx73NoG+y3fvpnOj5NKrlJJV0tXrfXn5yJbu8Rf
	 rLcA3zJJ+mtyct92cYBJg8ncjz9sf6MZJqDMnMtC5PwMAeVq3PNcTbvlmyJ7UxRhdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C65F606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C65F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IH3wJUfY
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adfb744fa6so9934111fa.2
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796141727; x=1796746527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=IH3wJUfYcyEGtKX6Ev8z9T5AyCGpubkdmFCZW8r2nBVLULxSOrcMCUk2QNh3YkR1A9
         ekY4chpNzo4nJ0rkiTqs5Qd87VltoB8KJzQprT7J6iN+2Cjzl0kCdt9NuIyrCi5IXY/V
         xb5s5ENcLYMn9WB0bP+TRKHiA1EP3UIba2OLjflDfYkM78Yjh7mPlBzFoechMg+0Z3Z0
         JPA9p7EBWiP3xFi7T3xP4GtcYc8Tpx02ZSFFFEG+4+m2wY/jTke5azksQpdF00DSCxDZ
         padEm6wdoDn7ks2SnwLJUkrzQuhWJVJ0TirjZ4TqJklGxrCM3LRJsRE/1PAM5IlXTARb
         3p6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141727; x=1796746527;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvIwN8lP/EGQV8ZXwqSAIqZtMwyWAjQrzttOt8s5BGQ=;
        b=CBe7NEtVXAVD9AZBl9vG7ZX3haFqXdA3G0bR5o/oYFasa9o4TYmC8rvxP9m01hp7XA
         /+5RL36BQ1fZAA0RiU7CQlMl8ztw5ziUjDfYtnRFQ43BWOHSTV3MOSDqujbeCeIORbQy
         3zfobvAjdGQAyX7Nn1LW62yrjhhnKEuCgSws4HbacqXwLwRAAxaGHEnmx1nY3hXThnqV
         mgKuJxKiMocu+7TjB82HXo01Jrm+EQ45sAF2mkU5eRe7NCLzgS4a+PFQF4XkqenAU+/6
         o3gLnr644JJCqXek4879xnrh/PuZuLo2NJxYNirEvEO8xONxZBRl9EDxB9qaw/rss54W
         WYbQ==
X-Forwarded-Encrypted: i=1; AL+hErGKe6rjtttyTA5IK1GU32W/9BiNQT2iQIZTBcgAJx6WqtG13BuhdaXC9G+Ia3fzsfv4tE2V0N1OKg4JQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ibyNgpCDZRtJBzqJ4Ty3fieQvYtbbHDaH+8Q8aTCB+ibWBSMm
	FLPlT/lOJYL6iFODAFem1KtclfKB4uwxdBhUmx7NlZvsHd4C/EayKoasD7QcLNn/Bhw=
X-Gm-Gg: AZFdTZcae5BYc+/CGDENKp3629WmMLJGH3RwLaOuEGoWpXVWep6hgnmYtSExVW/Obw9
	L/sqzc1K+IBPMDes+Af3qi87CWpWdWJPF1PxAEnufr9+5iQmWmZqGKBFb7j3G/xQ6gJ4o/0z4sW
	HkUXvO01ZmVwEhjnndKab0pBSCo05zfObwYFdq0E+r3LzBObIN7d+pi8l0dw65K7HA+BWAZ1kPl
	EwSfulHakrS+mG63EH7+C4W1m/4B5ZTzAAx/oE82bURuh4HqTSvAcbzLCNUno6RQDKDHC1i/32P
	4bnQdUh6L//LeHtRwBAm2G87dm4GqjeP+QI6ZdsaMXm4/JJaFrONLnr9Fy6xctGOmkKAdBE04cO
	NPIVX/WKBHBtc3rlEh60WMdV+X/bzxd6xUbwbFDyKDTCaNpt5tasiPVFl2+svfJP7I/rPEx9zqn
	5tJQG2ovK95295doI+13WxQVQVmuN8X7Ko47GX9aShpgATNjv53DiGOnExoSw+mQhfsqlF00W3F
	obyKnFWHWXBOgNoWYp4yGIGSR065VlBm1L3QC0mEpX9uUrtW31jxcaawj23mpWiGsRQ9JCPX90V
	r1lpWoq54pCj+VopaSypzRdxqQ7AtUFf3JRE/OBD5jXFst2Jhh+xbPBNGlumtdnv0/EfOyZItYs
	Yp1BMuQ==
X-Received: by 2002:a05:6512:1320:b0:5bf:cf6d:ef1 with SMTP id 2adb3069b0e04-5c1bc5767fdmr13897265e87.0.1796141727367;
        Tue, 01 Dec 2026 08:15:27 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm9295426e87.20.2026.12.01.08.15.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:15:26 -0800 (PST)
Message-ID: <9e468f1d-0744-4670-88a8-bddb3f7fac99@linaro.org>
Date: Tue, 1 Dec 2026 18:15:24 +0200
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
Subject: Re: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
To: Luca Weiss <luca.weiss@fairphone.com>, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
 <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 18:01, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>   Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
>   1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> index 9c8de722601e..4d9f37915196 100644
> --- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
> @@ -254,16 +254,16 @@ examples:
>                        <&camcc CAM_CC_CSID_CLK>,
>                        <&camcc CAM_CC_CSIPHY0_CLK>,
>                        <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
> -                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY1_CLK>,
> -                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY2_CLK>,
> -                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY3_CLK>,
> -                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY4_CLK>,
> -                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
> +                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSIPHY5_CLK>,
> +                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
>                        <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>                        <&gcc GCC_CAMERA_HF_AXI_CLK>,
>                        <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Thank you for the fix!

-- 
Best wishes,
Vladimir
