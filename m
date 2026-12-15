Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346074;
	b=roFd5rFrTfRaCsLHBT1yzwRwEU+u9zQ2W5oIvObCIYToYOA9UuO2sNY9q1jPiwsUS58H
	 e0f/5xVXfsg8WukJZdNmzuaHjUSaLEQUskbCEoHX+yFaM9gMobCdovys4fK//fQggFUHK
	 ddMkuKjg6tCP/uDJfDD6XLZ5f6L0Os4A8ZIMPBZlFqf3y4CD/qExA5YfFGl5Rs/I7BlPR
	 l9L36CrkRiHSpDEDaaFoQL+p1fv78KX/xY+5e75kSyg2ULrSnAN4A1QjaAq3vprRKmSsW
	 n6+rAr8t3MmRuXXflwRGvYac87hULgyvc7BqU3iP2VwsCNmOeooViL8CKH4b5JBKWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
	b=WVvKG3pcmZVuyBeVRN1bHw+0eptk/QIG3mwbYTgydPt/SLIe173ltH2+FEVNNdAOK7bL
	 kn2ohzweEUwTZ26rD/PHZPHOAbqDS7uRssmHBai+IaEP1pZIUUf/0RlFnopH0rBqZM5sI
	 yJ42VKsG2eWQJsB5P6s3v9IEfpOdzDkFSiLU5g31AurC61SlX4MGNKuoBxlwx93d/d1EQ
	 ZXxDkiYjvt8ds8Ksc1076hXGAgOkgl778JASGyGJV5AAwwPBruQSn3ntEhy6fJAfqKDoV
	 bh0gd+Aj3ZD+WJz614kZMIglI2Svg2G/mMVbcN/ovWHPbpVHWnWpzjJ+QalcEzh+2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2avsysA;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F961606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F961606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2avsysA
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so563944f8f.1
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 06:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797346072; x=1797950872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
        b=o2avsysACzSlsQzYR0APupj3SaH4CdznFdv0SgzAwhsbq89UJsAdoLZ+VHm+W3KjFd
         mempJ1gACwHGeyNev6O6pyaQ+K5N+2uv9ZR+G2I6p81YHgqJVpcgsdIp4atnrGADjadP
         vSkNb//NVFjPAf0yXcTpHNlPLjffNRU6ReyUDlMMxr5pW9jxjesfu+npyV6hXLAXQJWP
         vi6KtFp3yZtFCYrHqKsSPVsJHDIv9AtmIa6JC8wEQAIR7BmvgyoyKJX6Bvm1v/N4Xad0
         twALwEBbO1xBRpql48emVPsTGGNBwdlJAEM3R3tTMdSi612JI9wGrGKOFimUfhaZPhPX
         3cjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346072; x=1797950872;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44D+JzldEbwibTQ4ApRgcADXOm0qOXe9agT5EJZ4Gd4=;
        b=BLuw1Nw8ztiQZToNFkn7novaB5YbSZRESTraw4vdJW0/mAM4DRtzGr4n/updhiEq8u
         TdonLxhnIK7BiIuyxsqPxUF98aKjLutMFvL1b4zqUpHNWcSZ6tBw6lFTR7y8CHOkz9ZB
         mG5dT6xm4R0jzSOJBg+8cW7P5IWGqqLkvRetY5Rj0fAiiokLmSsbvHev4BECxn9SuJOt
         6e2cwZMVHHHSbN9RaM9ld+rQLFqSF6v7Jg2na8oHkbaTFJURtMg8319Yacc2GNFMkpQE
         6UdHW85EdsJe5AisJPk/3upWmI89zp5XpRu+GfNLftPym2VV9JJRGai3zHdypQm36BTP
         ai7g==
X-Gm-Message-State: AB4q+uHhLb5Qmo/61fEizijlZbxnv/U/4phn8TFJzbMiEFPTQ71Wh1zS
	kz/D8lW7IAvFNgUYxZt5/HakZG8sMUMY1MsXuZXgMES+36DmwKgMaL4UzoGDtirCJ00=
X-Gm-Gg: AZFdTZeP1WuHhxdqTMl2yh+eggqgq2d4YZEoxjFlt6ebnL19iacvzy2bWu+3Ci0vo7Z
	0PJv/o947SvqMQ8WYD6SaVqW6Pn/GEb6gCRpi5k5bmMwuuu+p0GYkVcO6rDuq7hEvNKMKGF8yW7
	IU0hLxzVSemN9II4syJ2p7BNGl5I4pCkICZNkFxA0ys8msVQ2tiIM5aDX0PrPFsz1a2jeRAUk3C
	u/5kuDqPDAJ/a8Ys001YzA4ro6ZD6TbbdYpYUSf1epaOKnxvlnTeoA49cI8i/Pl7Mg8MwMZMwKR
	kdikeH6MyHkJM7O8n0xhNTNrHFbD+e5Qm1dFFfcUDRHIENKZn3AwLIT1xGKpLNaS6YtyJ5sju0s
	crcxgaymDSdHStu5Kp4up74zLRjHkNPeS5Khxoc0FCSTJUtW+tU3j1PugSj2nztLuUCeCeZR2lr
	tC6gdi0dD3d2bRfUlNAR1sqhR/luc0+cKSSxYUTADcEX/yeo4reFyY/iTjGozz5X+yOS2YL1tyH
	K8fACYE+3LdGCM6uKI/XgL+4LVvZgyStjdew9Da5CgPtQ76LAwZ3ifOwqlkRAKFxc08bCG9/0el
	CIYbG1piX+2pO009wibPomBOpV+M2TeXRyZfoXTNIEiUcPXDHIIscM/NZL8M8+em
X-Received: by 2002:a05:6000:4545:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4e9256e9c35mr3339537f8f.36.1797346071933;
        Tue, 15 Dec 2026 06:47:51 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29526esm3929730f8f.47.2026.12.15.06.47.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:47:51 -0800 (PST)
Message-ID: <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
Date: Tue, 15 Dec 2026 14:47:50 +0000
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
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> When icc_set_bw() fails in camss_runtime_resume(), bandwidth votes on
> earlier paths stay active. Runtime PM leaves the device suspended and
> skips camss_runtime_suspend(), so nothing clears them.
> 
> Clear the earlier interconnect paths in reverse order before removing
> the CPU latency QoS request and returning the error.
> 
> Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration support")

That's not the correct fixes tag.

> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/camss/camss.c | 14 ++++++++++----
>   1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> index 189f4bada..f0125792e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6528,13 +6528,19 @@ static int __maybe_unused camss_runtime_resume(struct device *dev)
>   		ret = icc_set_bw(camss->icc_path[i],
>   				 icc_res[i].icc_bw_tbl.avg,
>   				 icc_res[i].icc_bw_tbl.peak);
> -		if (ret) {
> -			cpu_latency_qos_remove_request(&camss->cpu_latency);
> -			return ret;
> -		}
> +		if (ret)
> +			goto err_icc_set_bw;
>   	}
>   
>   	return 0;
> +
> +err_icc_set_bw:
> +	while (i--)
> +		icc_set_bw(camss->icc_path[i], 0, 0);
> +
> +	cpu_latency_qos_remove_request(&camss->cpu_latency);
> +
> +	return ret;
>   }
>   
>   static const struct dev_pm_ops camss_pm_ops = {
> 

Once remediated.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
