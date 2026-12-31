Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717483;
	b=y8DQE9TWoXLikJMsfS9nuwaE8I/B96Oiei8QWtmIFsn59MaWh4iqKfPWeIwcuOrau/1V
	 ey6hvdAu9Udh0QbiDIOdoWfvy1Rib3/IFPD45PwiAo03DGW+yUl2QHbyFNHdPfjgT2Rmo
	 hm6BJixd+0DjIn5ddL3UvC8LCFnUjhqPGu0f8IuBatA6H6b5wsOBLhXrHkr5R3ADCuLga
	 cJ1UkE9htstOTyeNHVssyDpTuxiZlTzLGgU+W+jxYWf86i1v5IvsB0wmOyEVrF5x2glIO
	 lE5AcmwQZscdToLNzNSzzM/eKihbQzzRJmGbEBKq/EmPyUSGt6MFHtkHytmF/DrRSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
	b=ZsujrQbcOsl0EvNKMcoYD3hB6ONuK9gpjNwrxkevGfq00yrOJeX6Yth1fylSeEdPRk2E
	 lWFpxpQBOIN95QylR6MarG933JSwuRvuduZXx0XCdUWryYq2ADn0kjSIa7SdB89+TeNfI
	 zj2kqUI+0ZEOp2r6HyJTidY/8ysOgsTRISmT86C93+hwQqwHC3tK34atgFqQBdE0zFyvm
	 aYn1pig0uXJdikK8WJyzvCDTRiOUMHjDIy1l6fr1/DwIqL2kWpS6xtOSFQ0VPBRwdichm
	 MbhSgxg09adOo3nQK4EPCFYQr5OwRCBxHHkzU5hfW9G8XqsCql7JeJuVqrkxeeUvcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28949606A683
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 11:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28949606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L8pIZMDw
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7078332f8f.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 03:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717480; x=1799322280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=L8pIZMDwW5qwEtBGk5kK83DFRO3Wc63TFLN2ctz7Ktg4/htdLOs/Rz+M8ADcbFtHrD
         jCkDGbgbrnuD70meVAXhK39WV7ethLpzv7X1unGpdqtIZBJ1D9teYCgXvh9X5agXl94G
         /YpHA9Nn/wGaWbwGS+jjUKBxwY9svNxZLvw6NgIN8Bft+gRjOh5Zy9f1ghBaxrN12bME
         StW7iG+hmRYNpeABLPq6/7CxDuGbNNes8NI1FOt1KDGrViBpRQYikbvP7Qq2T22Wnv5f
         GyT3yI5e5VmgWmFUFFUrqKuYULubWnjBo2aR5L5JIqxBNBbGnTUyp1Iori6A5uS02QJm
         U/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717480; x=1799322280;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIbps/TL+AeQBLF4bLgCNbYqO0Ww8X4smUTeAM80XqU=;
        b=SjHNREqMsp7MbF+9pF+lebKx1tr4DJ4C+hmPMsKQxKtFu019toNRj8SR7ikq+FwgAk
         4tnF0w2r60dal3mygBVw/g9rJMnExubMJ8RIHnWCTArQMIDvJWWE7uBhWd+ZcHz4XjVi
         tZ8PxQ3MwrOvHQKY2csD6NbncMdqNbEZeNhfAAZORC1UpzqN/qBAmVlgrlVDLgs9HMZ9
         x+sbEJG3IprStuT50hTMY/SOFu8cQEQD16yhIttKkoUzvp9LT0xXyeZs7wMNA6kbYWm1
         z4wU15po/kmpJhaIFr+1BQIRM/GfHNQ5c1086detP5AwwbLcP09G7IFNRTISWWd9p3WJ
         9bKw==
X-Forwarded-Encrypted: i=1; AL+hErEAuNB7Sf+Gd79YIP4pkyCzxK2QVFMHhTmaxexVknL8ibM2S1lcIRMqPIwf+fhF4FnXa9x5wskUC5M6pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBZYKaEE2B7nxx5cjr1YB7grmrGBwIdbfwmC25FJXCUKXXjZpa
	YRIcwrwlKFfeaJSYu9kqtSVyzgVII2lz3bXSmNwJpPWyQ27wpIkHFEQRmEGcXqlvGOKiSyYtU/D
	4sM/y3pA=
X-Gm-Gg: AZFdTZdHC/EZVJ7a/0d+vyzAj5wL+MI26LhgKFK9vUV3u6tRllYc7uISPPdJADonZqR
	Elo0mulnUzVhetqr5BfEy3ZHogSd+0BHLvtvapkvheGLup/8M2k5+YkrmlE6BMLgkdLxVSoNB8t
	yHz3AsD3pJ6bH4jJr1k8/uxYVUXrcZhGH6FJtcQbl7DmvluxKKE3A01U7WDb0yR4ROcm1BA3t3d
	Pw8PpdgjBX+k8xhFv+NRhqkdOCGSrrijwSrejzaJBTOyxSR0VxBFKSksudvVB0N9UAZ0qTA54vt
	/0HojlI4m7aEeaFw2J7pMrfbaq1fvWdipPjvN2twhUWHu7bGji5gXdo8D7Mv6uYATBWRcbtWF5z
	TPFebymcYccT75Y91KO0AeEUSGCRfX/avXvN9a1Hjyk7CrBWguXFAtYQeENaz1zVWvenREkL40l
	9MVAK3N+W9PrqX8rkaH/RLFrEBLoBjtJahf5/UKShVyYQnJ9RQnt6WCvyhDM5XW/tZHoKkBCLVq
	rtgauB+U/+CyxDjxAbATEW2+YFMheB9l17Dv6qwKda35IE2mxkZ+t5b1P3jKGokT/itjTb/yV+3
	2yLf7CKIEkK7s0K+k/coXb1Uc+dyT1xS0ZKYrgrRR80TlBImYAAcguHk4KF5
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr469381875e9.14.1798717480586;
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1194797265e9.8.2026.12.31.03.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:44:40 -0800 (PST)
Message-ID: <5d9f4c22-0cd9-4799-a1d3-e11bd7d93651@linaro.org>
Date: Thu, 31 Dec 2026 11:44:38 +0000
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
Subject: Re: [PATCH 2/9] dt-bindings: media: camss: Add MSM8952 Camss
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <h8PbtSc1ZwqtXFtfi0Urwtwkp-9dOnJlofH-DF7_ePMV9aactMVO1c21MpQYFyUs1cSSP1XN8zOlXMMwAgOLFg==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-2-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add bindings for qcom,msm8952-camss in order to support the camera
> subsystem for MSM8952.
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
