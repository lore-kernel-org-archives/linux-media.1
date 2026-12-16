Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425614;
	b=SJWrlCt/ZXSc9T47xRHQdrD3fcH4Dc8jDOS4URKw08/dlRx5ddil+G9/Pb/3hle8kWFe
	 Jl7gueOQAQrbJ5pdMYktGm+1xEvu5GNuwthm/3zaqfEzWgDbS8QQRxhLDYTHfYeRRXWOP
	 asJMw7tY/ibVzE9VzHheP+2fXo47RKFqHsKiQ20QcPhcVkr1PNPA0ZpdSri2kLbo1qO/H
	 0Xao0JAbBbRfSgZphA9PWafx+pvLei08PSUo2wJS+k/ZAy6BpNZI4ZoQp9ASiBjt5akil
	 EAr5FFQUGQTBHjvYNdxEXxU6v5ncekxx4TL+CungBg3znm41m2K9h7PHjgEdnmdZ9Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fypJul9W3nx++8+8GEBFwqfEzOTd7naGHkrITsq44fI=;
	b=LDgR0euIX7uWDsTzn7rolDNJ0Fqyge2Vok08oc/oY2uzpEcp9sQaBI8gw+orTGmKL0oG
	 OH4uAJQ6sG3r0gbNWkQudVRDYA+xLwDpoArzMQtl3E5uVQuXBQW95XrXwxiyTqzrdeL5c
	 TZoZP6naQlEJuufVJoopjYHDTRKjSF1KPGxeKthOLnNjZBKgVaYoe9TF/csviWUSSCpgK
	 Qs8BWOL8HWmQ3Odrg4wzGzdLALR6xfxoGyhHq/iaaCZ0ekLkbyzGnj79jxlp1fuy7z4n8
	 sxtCXOnnrGcvvgxzgtPCyXKRdjKdwVacstCB8GpX82Vv3bYKpxFA8aXYfISlshzvplw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="H74/0Hnk";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB6E606A32D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 12:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB6E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H74/0Hnk
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1564552f8f.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 04:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797425613; x=1798030413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fypJul9W3nx++8+8GEBFwqfEzOTd7naGHkrITsq44fI=;
        b=H74/0Hnkhp/e2ep4IASDx9H4s7qeQjyiIxGlcaJ3z1a6/0iAhkQmal52CQ3L4zgccQ
         yHPeDL/j8sM6C8AVcMJRLPFx6fSqZ3tflDrH2gGS0RGI+KdjeQHk3iBfD8lWXRV0W3Y+
         7Q82d4PL0DCjApbN0lnwVS6KuuAFeDzP770qBki+z6t+tOU5ZqmgyPblsyu14N+xiJqy
         6m5jD/350iDKmtYiRd4poJk0T2KlDlGC+0CBVp07LCoVENzFV7zlw+AYJUFWjLZO1BKP
         qyJvZKfEe3soWZ0KO3VQC/pD8wwWD2XLbEDeslN5bP70+KD7+C1FHAfLtxcp1LnrZEh3
         G5NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425613; x=1798030413;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fypJul9W3nx++8+8GEBFwqfEzOTd7naGHkrITsq44fI=;
        b=A5VfvkLYZqYid1kOHLTQ2+ijDJUY0FXuNmgQvlbP2s/DIjrMRZnk8op0cslivdmLa/
         h46JSZRIQH297Cg4ccucdOMtlGl6MzZhr1syQ9GDqdwPzwnUO7SeN3dO/W7VCMqgULqd
         TBI1Rv5mUxmF9+KFxMGD2cjIXv4ErcMueHZxp+4DXgn8D4YpPHYQK4Zvt4Y9J5YGl+nD
         iE+jwB2Q1zOEpIfGZ0dGBNnPhduXnuZyAsVXxSMFMB8dFGIISNi9DH+QRpGIGt2GW4jj
         3E8BxpEqLBMz4uxJHIxtBuWCQHDW9fSEVTh8v4HATd0oUrpLZDIVUIU/Eu0fmoGRNeNp
         kppA==
X-Gm-Message-State: AB4q+uGvbTHW0Zdk0ECezxgb1vFlQ/QT/d97QV9E2MQ1ZiJv0CpkQdAP
	EWgwI/M+N/SR4Tq8ClY4Gb6meZs3ixd3KQTNu3DqLu/+bDHFfi0/bRXEfjVHXfSdtrzoUZ4Aght
	shYE89yY=
X-Gm-Gg: AZFdTZeYgyGjROYo7iEVEr8UnEuaov5gKAJehhmDfKwBHTagK/DZ27KLYNpH/qlXL9U
	sjmSK3cW8LUOwiyhnfMJhgSOn7xRQX7fh/UKmE2WqQwEI1cboawl/+vhdpt3a0rZ+1Ffft0DZqA
	lBPlAPDHdFLzJ9JgiAGmm3/5lLuSfxhinnwAZRxNy204GtqqV9q+TAjS88EMemT5ghL0vI9C7sT
	3yF6xqM7t/KPy1zlmTwhXdRR7nnv/+4AAisXuJc4r21CzO3Glbeq0fqYwbvJl5rTtIMZe8kMwHx
	PpQp3LlOPPeUKNGyVy5U281gDhqjh1bFnwAqZ8RvTdHkql0Ze/MDCxvCUksg3isbewj5ej0c3sJ
	eDjlyQIVCPfl57Q6ymYx1vXRx93oR56d5jOrz6eg8ImLT5j1+TXaGFtFESjmuehcxt5d2Lgb1/R
	3U8VonzTc+vaRVkFf52z6lpmQIcoEl1Eo1kyh0Uz4AxUdb6XlDgwSZwl7Phl0h3Ks9T7eXSB0yy
	OFFXhtpu/CQjHPsTq2y2dJlmbm0/Hjxwoaj9olkmhzp4ZEFpPO74l0qe6Lcy4uasAa9o2gUdHEk
	/F5mMHBiptrZsW6050M3y/GcCcOgj7N7QyS4Ar9UVwNkPR8bSnHeNferwiCRCg==
X-Received: by 2002:a5d:5e08:0:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4ea7a97c8camr4512665f8f.1.1797425612680;
        Wed, 16 Dec 2026 04:53:32 -0800 (PST)
Received: from [192.168.0.167] ([109.76.4.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm5674924f8f.22.2026.12.16.04.53.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:53:31 -0800 (PST)
Message-ID: <cf95ba46-20fc-40c2-bb0d-db7a2b5ad849@linaro.org>
Date: Wed, 16 Dec 2026 12:53:31 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Do not use legacy CSIPHY mode without
 hw_ops
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 08:47, Wenmeng Liu wrote:
> When no endpoint is found, e.g. when only the TPG is used,
> camss_detect_legacy_phy() selects the legacy CSIPHY mode whenever
> CSIPHY resources are provided. On platforms whose CSIPHY resources
> have no legacy hw_ops, msm_csiphy_subdev_init_legacy() then
> dereferences the NULL hw_ops.
> 
> Only allow the legacy mode when the CSIPHY resources provide hw_ops.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/camss/camss.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index 189f4bada15a0c0ae49ce2b39b10268369e1c824..e767be52d5057dcb66684586439d6faddaa72fa0 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -5369,8 +5369,9 @@ static void camss_detect_legacy_phy(struct camss *camss)
>   	struct device_node *remote;
>   	struct device_node *ep;
>   
> -	/* Legacy CSIPHY description implies the provided CSIPHY resources */
> -	camss->legacy_phy = !!camss->res->csiphy_res;
> +	/* Legacy CSIPHY mode needs CSIPHY resources with hw_ops */
> +	camss->legacy_phy = camss->res->csiphy_res &&
> +			    camss->res->csiphy_res[0].csiphy.hw_ops;
>   	if (!camss->legacy_phy)
>   		goto done;
>   
> 
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-tpg-fix-b1869aaafb25
> 
> Best regards,

I'll add the appropriate Fixes:

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
