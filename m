Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717225;
	b=gJBy6lpgzvSMZ95cyWbUlYIaI+AbYauD9NJRYU9RRx5ms+S1VjRv2K8Do6EAqfaLNHVt
	 3GcBxr/R0xpcAWqQBPNObcDGzBkCzdzCqzyuo7qs+QUVFMBa5CdM57uhrkvGcMP6KlurO
	 7dhYktuSuTBAoAzMw6R1zf48fgGKZW0FPmkABgD1GD3sx0KH/pdxwhBx/IiglzwCXNavr
	 XlOlam/y3Do3LO8mdCd0wEK5qwdquewWnpKa+8Rl4oEQWd5qvC2oNy5/jAmI6QFOYOl6U
	 G9naU6v9PndwIeLCLmNUlTyNsQAKBXzhDXkoGtebcIv9Zr1DzLyrPnOijAnTo+BqWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
	b=XpVtyMGCSILCeM31lIMfCjqzWdhywlZY9zo8mdzKFF+6DhPbEZUqYqTVjxHljYYPEjYp
	 NjeY5vVJ16vdb99amgCL8ZFPzadbDj9DBFheec9Gq5/LkXSpidHvAKv9PgDmeEmeMYLxt
	 U/t+Epr+nORotohz8XPBafHShHKA3VchEIAT0xB1EdoYeJ4sDtPirVqjC+50eWF4l5aK3
	 2Qv0k5sHJAeayGDuYgJaLPxGBY10WqVPNGhuWKlw51cQxARPN9bBsYcXrneAqaVsBEH9Y
	 AyrJ/Ht7ZnGfmJTybxqx7aBd31Vnd+W9X1Zxjm95AULdDDDpanuCcPSclezETaFvpqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Mgj/jkdi";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02AC606A686
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 11:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F02AC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mgj/jkdi
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4453658f8f.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 03:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717223; x=1799322023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=Mgj/jkdiTNYRNjxBJsSle87D+3EMdxEUmlF+k8Sk1fqylgrfVdoY8Sy3VvuG0OdXyI
         PonBeUlJjmJMPZ5pgnyegW6KGtMZ7zn2RbDohoILQUS73Lp0sFaidvALy1CXLGZTGUpx
         IkOLwdC97pfQ1+8MsN1Lqt3vtxspznw1WWLVdqIwOd/c2/XPsn4nrxyE2aYzEr5E5QYm
         dxjS/v9Mvjd3LGmimO1/YcIkAs9XzEVBUV7HLzy2MDjU624uVJRgn57l2M+zBFQQd36E
         WgPrVVSUYdVcSQf0Ka6ZM0yo+bgP5R8uyzOYgYQhEI0nmCQrpA8BF1P7g5+HBUCnH+LJ
         ORNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717223; x=1799322023;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=UFtQcuCYq4RgO5QEMyVT0mYkDdx8/EvmUvbVdy4UrkyMWelbfk4Sans23s5Cmr1oyg
         2FOC0aZQUgUXd1QFVWs+6AlKCuB19qj6bPrevJYvGjWGFlbJt9fF0FG0EnkUP6hsRYgO
         LYbsTR587Bz8AaZbKIMq6TAOmdwNQjAoL7yCEnxWkLkHw55i4MO77l12jwCdFCN/0/5d
         BZnbWLYfiOsSp226O+iCxiLoHIKxFgjQd3qXuHRiZ4yD6odWIHSQkHZb4fwjW+J+PS1M
         u22hb6Zn08NP8W7314oCAouwWs9meh3vOAjQieNBypVwlvWVrgs55yTk8t/B/BXW3UWe
         rE1A==
X-Forwarded-Encrypted: i=1; AL+hErH7G0YPBhN6WuXBowP3e+eH9J3wYBf2ft5WNk/FjhD5FH2F5vCILuNghvPvfnIxs+e3hYNOFnNdUBgwXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/b9NFmVMSjQBVluymS8pL2btTPMHxoN90Vq66Ub6mwKYQYnve
	TVUVmiiJotiZfi0njZ1cE4CtGnil1rzwzyYzU+149e4x74Y8TYEve7+O82rs6O/rdrE=
X-Gm-Gg: AZFdTZfypTEYgdXLh8P/SY+TynRPHMuimWvva4uV/oDKLCKs1kEFn4WBpoiyqs0yjvE
	0ByYQ/w5sSuKrfnlgeDvG9oD7OvyexjkwhQWcPdADW/cKy0SazexHT6QrE2DstjITXn+VEuDFhI
	g4YADeq5YwiawdowxwypouDVksCLzgbbOhEogIR4nAT4Qr/LaVfJkSCJXjwII8z00is4AZ1rjDC
	VfUUz6UNbk3OFGvEPSOBoHaEyUdwg7u6Xo8BptqGRRf9E0V22iorXOjskOYyTEOQPSYlZB2m0wD
	WA81C/EUoJXTjPLp0GUZ8TcJz56vn7bX56awTaA21L10CEwiLMYZpDuEPnzSQl8HXWFZKrO4TX7
	GKJwexPmGNQbLEaat8Cmy1T1aw42klUGiUK/B/resJdR6Xw9EB8Hk4ewd+QtEZzEfiWxou6HnCd
	5eobtO1/kW5tUW4ZhdsW6/KbiNA4cS37CLvLG9B+0SDiebRHtecldg191Gf4KSCU+JbITozbA6L
	m7+wgsXtYfUsUgsppO/krILqt8QIVynXzqDk5JbXOy6al85p4B7ga2XQ65Ur4kQT8EuKxZh7ZVO
	puZyiQIF/AJf9Ry41YRg4OleovARKzIGcUnKFCvCCupLWj9Awj3Lyj0P+VDf
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr455258255e9.4.1798717223341;
        Thu, 31 Dec 2026 03:40:23 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1097558945e9.3.2026.12.31.03.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:40:22 -0800 (PST)
Message-ID: <89992d68-53a5-40c9-a2bd-2bc57e9d9963@linaro.org>
Date: Thu, 31 Dec 2026 11:40:21 +0000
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
Subject: Re: [PATCH 6/9] media: qcom: camss: vfe-vbif: Add support for
 settings for vbif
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
 <-aFlW6-YZzG98WaK8a8ZLDVaAggt1RP3UrKg2_GkC6pZ8eLSDKzdq5Q5aYNicMgeQ_5IVOmwW1MqKY7cGLwreA==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir<muzafferkadir@mainlining.org>
> 
> VBIF settings are different on MSM8939 and MSM8952. Convert
> VBIF settings to be specified by soc specific vfe resources struct.
> 
> Signed-off-by: Muzaffer Kadir<muzafferkadir@mainlining.org>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
