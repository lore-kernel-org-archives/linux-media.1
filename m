Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424169;
	b=H6t8gjNQ4GPOyWuFtSgpa4lfCfuq2b3NSulw6BuRtlWpIS9lzQq9wvdwN3JlIyFb1jGp
	 y1aof7F+lXvJBvdpe2ET9Tsx56LO8TZ3E4M7QDc/8f7adIM1eIEk0SlClpbktv4WoxurD
	 QmDnBqIDpp8+vThWOl8VcsiA4rcb1YiquSCanVbSlnfRPxH5DEGZiHmiJGhMifWaomlLT
	 FN45KIMGXnzq0RnC6igSZGqodifB4Cshx2VeHfvQ2/cX0d3fWbcSQ9D0uvIv+kMW72P2v
	 kWvNeS0d2ucRRxloIWLhDZCT1cwSh+F3AU7S4CUH+SmHR1nHqU8F1Q8kmow/3sY4dcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
	b=JWcJHNLxRp4mKuNUKTjPwkFAny7JjzmBn+1syAvmtn9EKztUTbYS7Cp9VoVEAfA6IBEP
	 Q4wI6YfNjxfc0UX9epVbQOf+a2+OvTvVNSl8OsFJ5bEPIX/R9yl/GQu5M/NQtPVWCYodE
	 td1IIb/MHj9hGkrl3ehe5Ut4MgqnoH2YZiPXrlqXJSEYz0fazdsWqU5/MOwQse2zTz5ke
	 bLjYtF2+oWv9Fwb99UqHzis8usPBPl8qLbBLoF1/y3TS6ObJu7cdO3JbwOQbBxKsl/NUF
	 H6KjdhCMT/3Op1fekEJifsMXOE3IkObL+6C2FJ6QFqSgUp3bOJjZnig2DausbyTZQcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC8F606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 22:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC8F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Oag4YA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so10273735e9.2
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796424167; x=1797028967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=u+Oag4YAkcr18XF0BaFWeYTpY/3IWAq4DmjRvjuREEvCAoqiu3adyYmK0pDvgc80EX
         WMsYOWdC6Bk5F7fZ3FSaCt0VIOQUg5CkSLg82Rnnn1j2WlWnV67vaGlUHhh0uUEpYKwd
         lq0IcZ8eXtkQmz6mxHIrOP8J2lzXupv1NtfqoCMNdKdS9HvFtohJsCg33c7/Z7GP9/8l
         UPE7ZEXMcUK3zstKh0SD7BJN1r2kV+FRhmdOaCvOxwONqpioaSVXZEuo95n8htKPC9Ox
         rj1hZDS58Z3q+QRGrEiBIssRDB75k+4kxgGJD8HA+cwUzRyGulzbUoWPsPtc9osnVK2X
         nfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424167; x=1797028967;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48GkOHqexmMHYRBFQDSPm111I1QJcIH96x2+dGq/G0c=;
        b=mmTaruqtTWHujY/YQ1ui/VU9IbTOSRPGxEjBkyn7+ojnOVFOmG+43+r+7unG8SA0lp
         h9hwII0lHsooJUb357mc9ygBXBYMHIa26GYyTGGu4ks1pcxUe+y+4rGWSODpKpxdNJSb
         ACELDK/6ji4wEc3szhteQ3sM2E8BiuBKnMtlkF2EcNn3onPHGYbnymCWN5YTIqC5INX7
         +6oC4CkhdI0qaExh/c7sDGZBSHwBSnwIInsT7+ZgkVRJpzQkjKoEzYpBMCMymL4tRhYB
         SmgBqc/370KHi1+KPq60KPyX97jKvbjTtvjI1w3HiWsWFgASFaocvIc3vSDzGF30K5Uf
         ibTg==
X-Forwarded-Encrypted: i=1; AL+hErEekpg8WtnMOSEp2L0qiDFroy8JTISGrXfYxSvtVlKee6mmuelWDd2B1apaiENnydCHDigUcleDgMlK9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/BycCLeB1S2tUqRwxgrdoMQwGhPZVRCq+nDM1XiQTAXAep6xae
	Cbwl4PcyumBqUE3owTdwXjXk2hHmjyIqVBc4pXb9csH/IWrGaE+tf1fi0Fj3O8rBGW8=
X-Gm-Gg: AZFdTZcH11XzURJRSriVOHFaNDKmSBXgbX+LVPnaZ5f5qDokpG7mnBUkdAf/B/AYMln
	HScTZdDHRGCdKg8F7YHXLVfPiNvi5UW/oe9NK9n6zgTzH9oM0PjNsnaJ0a3iq6p6FPu7M/peUk+
	G6h7JjjaiH1oa2EAvRRRwedrpmjSTtcD8P11X4OJ5RG4jjz0j4Ry6OLE8eaeyXwVBekb9s8u4E+
	3vmO7ccsg95JakEZkghYiitDHGQaxxRvBsjYvlTnExFbb2RewWbHaKqJbntS+TgmiyhLgA3r0ko
	4bqFS5ZSLDdTuZQ9kfI42rWqZIkSLomC5GqOqyv92pgwmPhtnEOnOq3+g+AU7q2qpFDtJb9NQYF
	DlKy3ZkjftQVMjJvyikzwBHVe8ZHmUOkEqQZBrltawxtUYjAYkGCGJkoYo3Ry9qYLa8A6GNOlAN
	zLRsH8LXFL83CzM+gE0D0RXsyKJIQGa6//TuEmq/Uh/ZPThrR0oQ9/Qz9NogHNwNf5J4e5mJNLR
	L5Ud0a07JiwMyI/D10dJ9lFDcmhPcnHF9EdFr5y5AGzNWK4+f+C0qN4jsIPEt4FVC4qW5w5A7I4
	eCML9XbJqgOuj6aZV15fK6JcLVIX2FT7k0vCZU61
X-Received: by 2002:a05:600c:a0c:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bbeb8c97camr67023875e9.16.1796424167408;
        Fri, 04 Dec 2026 14:42:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.247.239])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm180852025e9.15.2026.12.04.14.42.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:42:46 -0800 (PST)
Message-ID: <ab5b9790-26f7-4cb5-a278-5f54657e36b9@linaro.org>
Date: Fri, 4 Dec 2026 22:42:44 +0000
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 13:49, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.
> 
> Fixes: 9bb6cfc3c77e ("clk: qcom: Add Global Clock Controller driver for MSM8953")
> Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
> ---
>   drivers/clk/qcom/gcc-msm8953.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/gcc-msm8953.c b/drivers/clk/qcom/gcc-msm8953.c
> index 8fe1d3e421440c42e50fdee1ccfc8cc91794707e..8aec5600e8375752a7882f15fb978bad5309da28 100644
> --- a/drivers/clk/qcom/gcc-msm8953.c
> +++ b/drivers/clk/qcom/gcc-msm8953.c
> @@ -964,7 +964,7 @@ static struct clk_rcg2 csi2p_clk_src = {
>   };
>   
>   static const struct freq_tbl ftbl_csi_phytimer_clk_src[] = {
> -	F(100000000, P_GPLL0_DIV2, 4, 0, 0),
> +	F(100000000, P_GPLL0, 8, 0, 0),
>   	F(200000000, P_GPLL0, 4, 0, 0),
>   	F(266670000, P_GPLL0, 3, 0, 0),
>   	{ }
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
