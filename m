Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108256;
	b=gNasJ2OaL+7PwLb09zSDK3INamKc0HiWhZ+Wvo4IqmQhmrTnxxu+WOnMGwd7j2VXRAy/
	 veh/jmQSPQrczKbaYZnmT2Su1e92qXRr8XUXuepA7hM9TLmWvHhORqz3XOC0s/wPlPj3j
	 wKRToblIG0/fMBeXBID7smPIN0ByRTX9ybv5h1rv6sDM+CSyr/3pJBIiJOcqlNqpxxolM
	 Zwxkq0vc97U4NJr+YcNVP1oV0nKwvei7lUWh8iQ9y7nMN2t71Z6pht57p5aLyylMX+Hvc
	 Tbi5Ye7iY9CfudkKF+3zGHVDgtTOSzC6HDncTrt49m6SkJvhQnPnj+z+5hvJAu9aDHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
	b=vEMcst9tQqiOT2nijQKDC6orHmrXMtQNqG4wZ59HkQYLYBjphmv3GGh3N6p6RF9B7ed7
	 UZNg7ZLZCDN6/TwRKquxJ5XLbYz4a6GY3c8kpa9L8ur1W/wA5I2jA6sPRn+dzkE2/GmHG
	 nCBhZi3teqkviskFCUhNa0vf27B7rathfuF8k0nt6JH+3oPM+jbA+DdE6Igl4mEKEhoBt
	 Z1Bgp22sWOI1nFJ/et3QnPqacDCerXzOjy9N+OY8i/nCLGX5DAJDVQu5VFx3kLy0lO+SX
	 grLUZ/uxlcAuByPi5rY4oz9N+cnYN2T9mWUb8TnEfupc2vsjOq0KPodnKfQUUQJmDmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80EE606A321
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 10:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80EE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HaPR6naZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1588446f8f.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 02:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108254; x=1798713054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=HaPR6naZJ+0qhdbH4Jun6kRic3EUztHJ3r6Li8l9AZgkLQRhutZa3Dk5ekhgmw4EvT
         vrgro7UFoUKmtyN+0ZEL0uuaBa3mRF5xIU+VvcZh5fGwr5oNV8/PvhIgZ2NCFplbXKwM
         y5GBYEDjxcIssGBupmC3GL77Q2RIRI9RzYGZkoqtDioQ0Xnva25xgB7SIYGWjuwcYqWN
         pF0BQVySMnGBR/MPYg4K83t+lgPe+mlEM6LqCLOw6Kguovzc1PgEEfBPI9FqfUa3ReF/
         Sa6Y7rc9LH88WWGU9ozK8+TruVZ1+v5pHHibXmslVDt8b1q2v9gEQYOAKKzkTRARz3ND
         ztvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108254; x=1798713054;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sx6ZdEjZkE7nZDu2C6f28Or4IxgliPb6xnHY4g4OD+Y=;
        b=bJVfApPGfMZHanS7JJMAIgrmSCy8u49KN7Dmq374MuKxhOijBIUT5aWNnAyZPC9IC1
         FFTBMbfrFxTu65/O8sh9EU0jsyY325ab0cMw+QQj7JqsLt8wa6ifFadvP/UIoaJ//dYX
         vMqnk/TaryYm35HGnBlS8hglMeFxaue6R/y+upK+wO+05vynGKaXh2/JCv/X+ehbBLau
         LKUG6ty3vbSB+qMq4wS7z6Y5s0jtTdjOQCY9EfQhKec2CVAtT/bqEMdGKeD6HYYo9Hsn
         JR4b+Tqzm9t9mAgNV7rCwFDw/VU+yRRq9CDmMAcafZqbRhXeKkX0yzz9ktZ0ZsqUfsRx
         jRbw==
X-Forwarded-Encrypted: i=1; AL+hErFkL2yMSpoHlw65wIi8LRyD0+H0JmkgXIZ7vhMRaUPpUP11gZ5I4ZtkSyf407ls5R78sf/RRtO5gDyCLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+zgfBb+63ztfOhPLutR/ptxdylEa4zaL5DFQn88K5E3SIFeBS
	M+fBfAQLFJNxIJq1Ny24unSNQytB0yRiNtyYr1PguH4dG9wEzv5zDmXgphWqQYYrQoEjtPQj3LK
	Pz1RU+ik=
X-Gm-Gg: AZFdTZc2e1bI3Qf38Rkzaz4IpzL9Jx2S4Ikt3O17fKVgYMkemFyRptwT09pXoO/rj5q
	J+23gmIN+mzC74PmRg7SAp0lPAufEZK1QZsj4moTDv8V86X15qq9KeB8gUhUW6NN/TtRdE6dLVZ
	7yJDaeoI7wdkkP3q5NI9lKuBX7X16LD/9NE1CNyql3L8n3IoopwJ592clJdAwA+z2sHMaCs9vmM
	Z6VgqN2Xf6C3tsUrQXGNYP6uysCN5q5xNUbYtizfnQHQzW1rzwEk3hssS7a8RuMigZkRrxTj6X6
	PCDbM/yHNAEu9GxQQ3KW9kcbvTEqVDmQ/mvIzEDby6ycZ6UOlsvXebtLO+VISqYPyJJQLqi65Q/
	MD37R2EgeK52lo+GS8r/q5fXCEu5EO+euM8tWmw895jKVWbpjNm0w6vhUYOwOHlnk6DOTU/r0JK
	gU+epdxa0yRR25jvbaVmjdIHVat2GSp8XPe4w9/OOwWIax4pKzzx0Uj4CEyNIMTK8nfTIKT3eJ5
	vlqAjSX0dUW19TkANzc+tKDZA+sXKSCu4T19QbdZ9wDY11y3Ux21wxiJGHniyxUNPSk4+gg6oKv
	d3WPSHW1A1tW8Di4ZPz5pTx9vWyI294SEX2MrvxlIfmWoG/xdL8r+tcSxw4ORSFo
X-Received: by 2002:a05:6000:2381:b0:4ef:21d8:f24a with SMTP id ffacd0b85a97d-4effb7a5c3amr14935556f8f.1.1798108254164;
        Thu, 24 Dec 2026 02:30:54 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm11600753f8f.36.2026.12.24.02.30.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:30:53 -0800 (PST)
Message-ID: <d0b00c43-b2bc-4d23-800b-9abd32c9e9da@linaro.org>
Date: Thu, 24 Dec 2026 10:30:52 +0000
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
Subject: Re: [PATCH v2 1/3] dt-bindings: media: qcom,sdm845-camss: Add
 interconnects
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
 <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> CAMSS on SDM845 reaches DDR through two camnoc HF ports and one SF
> port, and its registers through the config NoC. Describe the four
> paths, named as in the sm6150 binding, which has the same two HF ports.
> 
> The properties are optional, so existing device trees stay valid.
> 
> Signed-off-by: Erik Peterson<emcp@enser.io>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
