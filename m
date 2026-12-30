Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626876;
	b=ehtoo1REVzARhc/IHuUF4rU9aC4pWRQKYwXcasUk1u1eF5nPYQWf3jLrQIqXc89mR6Al
	 tEZwgjhwc1xfqcR6UUUqx+J/GDDVX+ZocZ4shZEIQhrrzmSTW9HL424DjBKjcqlZC3W+B
	 +UpupfjVaKtowm0d2eOwR8YP+/p+M+rWVY3yCZpkD4GHEqnsLhiCQRf/WZWSpx3gFyrK5
	 EwM01aQKgG7WQZHMI5D4ksEgQV08w9n/XB4iX5Ig+KFkAoNa/l0RlTFYw5dNsXu5flSBu
	 IRH0cL1yOSRLHc1y7WHLg8RDth1rQX/5I1DvZ++soN+sdTYfrvFDyCayJYwWKi7gG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626876;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3xAgbPBKzFvOVm90UYetxoW79axHKsE4kCOnHYkz7RU=;
	b=OBGJSP2tOmvbVSZ53lTofDFtRBINYgza0ssA/25IUGON/mBVyofD3Zha0DEO5FDsOyyO
	 iaf1ar5+zDxQVIpkGGtmR9XisGYdko8IcGENXJac/YC48OvhvGiSk72cXnxWMWW6h38xk
	 +Mj7SLYAh+NaRjekHk0KGsFyMvBVPTh18sh5QqpO8LZsklYcO5941VGDXhd8vMeBhqXV5
	 p03hIcaiF35iZzZf7ZZEIZo9OJ/MbLaGA7wQFEs1LgHYSJTyoZjXJDiU1cKjImdGXqMNw
	 bE/pM4nIs2tMrFLxX8UKk7Bu7I5vbONzZ2OdOe14rm8oWDOUY70cBGYn51VbMOA8f/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYOFyDlq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C75606A335;
	Wed, 30 Dec 2026 10:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYOFyDlq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216E71F000DA;
	Wed, 30 Dec 2026 10:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626876;
	bh=3xAgbPBKzFvOVm90UYetxoW79axHKsE4kCOnHYkz7RU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RYOFyDlqh32crFWNllUgqtD3kCbumthemNRSIOc31kbOzFe/PGBJ1SwIjoZw22C/H
	 l8VxzXGEU3Hwx0Mdc7QskDL21Us0aiBn7+eduTYbc/ribg0D8mgfZLmmQRvXXnKFhl
	 oHo4gUmKiHkMGycQOQaZNdPpasdy/SS7AMgNVar7kEroxk3HiooxQKlRhhf5aI9Imo
	 /DHjsA34SyQeJgdwm5rjS0Bd9G2jWQrdC/uczyLnUc9ad9Fu/sQbQuAIce8+9gHlXg
	 i87+6vaNREMsqiYUGMiCHbCfdPJlPNkErk7IUgZWZ7pc5AutE6PxD8Ru0sdSeMLOgb
	 uCqjlj8HzpLSw==
Date: Wed, 30 Dec 2026 11:34:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Suraj Sonawane <surajsonawane0215@gmail.com>
Cc: devicetree@vger.kernel.org, linux-media@vger.kernel.org, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add SmartSens
 Technology
Message-ID: <20261230-chirpy-berserk-seagull-12d198@quoll>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
 <20261228191001.19030-2-surajsonawane0215@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228191001.19030-2-surajsonawane0215@gmail.com>


On Tue, 29 Dec 2026 00:39:59 +0530, Suraj Sonawane wrote:
> Add vendor prefix for SmartSens Technology (Shanghai) Co., Ltd., a
> manufacturer of CMOS image sensors.
> 
> Link: https://www.smartsenstech.com/
> Signed-off-by: Suraj Sonawane <surajsonawane0215@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




