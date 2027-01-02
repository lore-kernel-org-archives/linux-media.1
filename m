Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888621;
	b=j/v2RaY9F4A76Fxp9bhbMG021wMuCbTGaw2V88e/LTzS2Jt1QJt0qBNCM2QbGpLscaEs
	 I3YCX+WEJNWU64mEFrpesaFh75fjq6f/9s5p51yeGPx6ubUPxuRq5lnnLQa5XeQqlrRSM
	 H4Ubh51OPIv6wyVgto2xMfYVEiJLCAC6pPSwC+NI+wY6uCjKwa1TCOH1Zdo1Q/JXW1VwS
	 9xrr3pYVbqIcrNtuHdiGhNLSRNCpB+YJmx0TZ+MaLfDU4EK/ic7PPT5AENNkcINRPYQFP
	 Ds/tvQ3m/6Yr7UMSkL80utpaP/LEp4lK6Y3Tj/KVsnI18+lDY/P4KMI6yqNEWGLOGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888621;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2dtN4AKkWOWvCQEELaIlfJ2Xv2GGqQnd9zgTBtf01T4=;
	b=xEw2e92Bw9AjJwSomvGptKTr8m8ESJSn90ySYZhIOhHykaYYPmNn8cJVSA80OeqRK3C2
	 sYA3kMLgImJ9sdQtnTKZci9KdCkMpuS1GfqJGMQpzTgELRTk+x+b+JFYjn9kIOr7Og5wj
	 KyTenvKuhXZyKONhSuh4rtyNsrGM4jXKNrPW83yLlR5X4STA5sUkEPYQXWXVkDLdxfU5Q
	 ubpu6GwWl3Ad9gtsjWi2H/BYv55Mk9wzCv5DPWz11yYEXtyPA1BmFusuHc0INrTTrQq2o
	 FmhabBf0KjMGjur5+heVSX6DYYgwV3lcbq+x3NyfHuwRsHFONdMevBCLqVeaf4oTAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKns4zo1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C30F606A686;
	Sat,  2 Jan 2027 11:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKns4zo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069681F000CA;
	Sat,  2 Jan 2027 11:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798888621;
	bh=2dtN4AKkWOWvCQEELaIlfJ2Xv2GGqQnd9zgTBtf01T4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nKns4zo1wbi5FXt8LysaT7mMDsRCgLJq7gN4R7u7SJBLFRrXpSN9MgDD11CBMGE41
	 MXeg6lnMyM3oZeEwJ7/KEgRz5X7G58VThp4/ldIVgvUGAygTzKxy0qXJI7EEFY9Fng
	 hDK2jJJXYiuEECGDHZUShMELe6KfDS8gznQS6qI5zUNfR/kKqRCTWoobTTc4bEFu40
	 GnOVSEipOZiS7RAsraAhDit07ZVD4xh7dlojEPwXH3ocwjLhJ/9KlEYD691cuwpd/h
	 pNrH/Cn338PnVb3a1mwPUQ5Dc1kg3KwLUbF3dnOE25u6uXs07mNLgIFGUUbe5+KZPm
	 bEPe3iiH8aoIg==
Date: Sat, 2 Jan 2027 12:16:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Edward Jessen <edwardjessen@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Tianshu Qiu <tian.shu.qiu@intel.com>, devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: asahi-kasei,ak7375: Add
 AK7371
Message-ID: <20270102-magic-sarcastic-porpoise-810e31@quoll>
References: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
 <20270101-ak7371-vcm-v1-1-cbd2bfee7e70@gmail.com>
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
In-Reply-To: <20270101-ak7371-vcm-v1-1-cbd2bfee7e70@gmail.com>


On Fri, 01 Jan 2027 13:25:43 -0600, Edward Jessen wrote:
> Add the Asahi Kasei AK7371 10-bit voice coil motor (VCM) lens actuator
> compatible string to the ak7375 binding.
> 
> Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
> ---
>  Documentation/devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




