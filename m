Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108500;
	b=vlcLa3J0ivBOOqUj8pDrQ1SeJLIgqlTpX2Uz3Hu5oZObUuGmxwbFDD0cyMajLJnKm2Ru
	 X2BY50PmxAJ26x4CdhbwBDOh78OUAqFSyFlhUcmRlVxWHL16cehSFHgowAdhW7wR0bxOJ
	 T/ncS/7qGYOXKnV7yMegwKxOEjktQrxEUOmDk+Sk6z0909eShMUmRY5BdkLKyrdgvcbSS
	 QnPqcIFDEk9cmca8zgoGr2wyCX4Wc/PvCL2NP0Td0rDK4L/JozOw7uehGNaoGrAwDVRV1
	 gOYhmI+51IJMZUgXIaT2tYbARNt1zq3CHpBhlXW59kYI8PM1ibMdQru/rdvh+61zSzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
	b=jjA9lM1FMaj6uTKsqRre0Z9XMxdfyvU19oclD4+B2VZjUpSffRYaZfQktb3Xi5yJkyyp
	 sehtA1Ax9fmLM9OlJJtTy0qEYYuqsZlBOU1UDhCQjOw/9VQPKoTMa89ViDg+b59ua/Qgm
	 uTRkQ939hs6Js3+63/EUUB4lASkGaLRxr10Oh+Xpv88KiQA8T8QLIYu6ye+a1KHLh44mh
	 79mGw7mkIheskXihrQTnaNnTBewMfBQSSgaIVwWMsg9N7VQa2u6mP3C85F5phbNvqFI5n
	 MvlyZJRaKgF6EuXbjdV94vt1AZGnJQzeKDfTtptdqWckNlbVetIdPwrgNQEF22K44Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2DB606A680
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 10:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2DB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rWcokGwi
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1581590f8f.2
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 02:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108498; x=1798713298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=rWcokGwiozOPwWmIvZKyrQFDPxGUINiN5+oEV7mkw7f1mLVjz85dB3OttdVC1MKMPa
         sy0vvyQm9YYzKKvfhayGoH101mHtBG6K09HOc3CFLL8+mmHQruL3hGktRVeeH/sY/4DW
         kOGnJmbWijKzv8XA1dNgCifdccqG0+nU0ol6WC+EKUU1BTD/CVNFU1EyoMy3ps0HOr9k
         5DJLs+K9fHVXnR/nezq50JvURfqzo9UGJVRR/QhI9TcTkQ0FhnEbsOyER7VovoZyY6OW
         TGv1AqhnpOhVsmE8LWVtENvFpY78PwI0tjBNOoyR/B5poZtcU8hM2eyi4GEv7lswEuO2
         lYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108498; x=1798713298;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW+DynLkA/4N0gj89LA7kSbOuSqg/Y9saATKx8chOrg=;
        b=NEoEbNo+ZtUity0fed2/kcqXoypYwq1Egaf5wjG5GdFsZ1zrodYym81xeOTnxUGlJD
         ulV4ckciTjnOofuz5JCo+gS0bprNJ3ZSac5pXdQvRBaOwf+VSrVqLLmPfVqa9kORwmzJ
         hP98iqy47AWDtRq1DaDbU3yvzjs8WRGOfmcQxsbNqJNN4Dj835EgRJ894bQYwF+32zXs
         aW8yGExOUVtuhfoMnBHprweuRTfW5R9rXyvGHUjVYWMeWqO1RFvcOYMdn8Zv2BI5Xusq
         QYZk2hv6BJXbsBUPaEUOMWZ7p61FLNd6j7mJXDmJTjCMosB0o8PW3pDGYXDpGlhDdLbV
         hfdQ==
X-Forwarded-Encrypted: i=1; AL+hErFygxSIas7fS/v5n4HLCM0yERDOQW7OyjUHEb7AS8pNr97i5H4sb/G8pM9pau9Bak88KF2NqwsymJHvwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCt1GBoceN5yY6QvU1xDDMuSkhGHvIKY5EH2VINZARw/or1Tev
	k7hz0ou1VqQJdXX2k/somHJ4f7RZzApbDiAZut5rnVbaVb0nTqIQRjy5AsNcOTmD+jU=
X-Gm-Gg: AZFdTZdiWbRhhNxhlmyxIm/YiEkLS5B0aAoOqbaTXiE/0lUeiQrv7trjl0l1IHMEtwu
	BH1KhwfDRNCx2CkfSwvbygwrW0uMLLm4HC58XtC5Ib6dtYl95FJqn1DtlsAaPoWQXRoulHY1nnE
	UpIcYM8B2AjUTK02mZfyyQclRtioIN+JuHUd4Q8J5fgEZf6J831EanngWx0tnennkLR7dPh3Gh+
	tNgJDZdGc8pHJWFThY3EckGV5VOPDTEa0EOw0hKa/HMhHiLnWB7RwA3Fx2F3YON7KwiDIPplCAf
	7cj+GelvL81DlWFQYrdd/zJAa8KfEl9hZxJmxtr1+JghZiSw8YXJByliBQ92TxKPwTyqhKpLsw4
	iYDntJCmAc+iH1r+APvFiqnEf/kx8TrpPjZUnblSs142b5Kx1y7tNPJmPo2yZ5mjqHOqTsKtwLQ
	oNd4QMCIvSMoaQBklAWKRABz/0dj2wzdXjjStNqRTKn7uRJAdwwgxdaogPRvjFEi4dPJ3/Y6IXh
	GaAhLMq7Nb38eX3MILCqM7LoePUNKxTrhpJ2zj3kixf4Rientm+frq+Q2j/wt1aJ5W7/XOziRN1
	XfHec4GGBJlvjlqvd1TZIdBxQBcH98cSCNhOAVoKxNLblYz02vg5tzrG/zUepjpi
X-Received: by 2002:a05:6000:43d7:b0:4ef:82e:c82a with SMTP id ffacd0b85a97d-4f00ba95d90mr12156382f8f.15.1798108498390;
        Thu, 24 Dec 2026 02:34:58 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm27116605f8f.46.2026.12.24.02.34.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:34:57 -0800 (PST)
Message-ID: <6a22119a-4b56-484b-867d-2383bd6b17e4@linaro.org>
Date: Thu, 24 Dec 2026 10:34:57 +0000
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sdm845: Add CAMSS interconnects
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The CAMSS node has no interconnects, so CAMSS cannot vote for the
> bandwidth it uses and capture stalls when the display is off. Add the
> config path, and the two camnoc HF ports and the SF port into DDR.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
