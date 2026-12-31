Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705439;
	b=mIBzaGmgXEcNmwFO6XuC0MmUoiqv+EclUUmD5kYhWYdjCCndl2iQGx0taCXHQnzxNe0n
	 cWirotfLi8HKs/Z9l0Me5gI1NxjnXDAarStTk9VoFdGKzYU3nMMWPXMHNNxt3DvJ01MBw
	 4riFgf1Ke31YfEfmWb83Fb1U+CSMcm8oYTRSWyJWYila9l0IcaVSCBl4TCHC2Rz0v2fAY
	 Ti8UYBkJ1P1TRIJ8yuZPX3w4gPCiVZr3Mh6k6XuNz6SYXnwqFQ7yuYU3qWOa20ICG8vUR
	 CuhPYaLqNywWPHto/DxNpUvYZBmuN0ehENibnV61mJjiUCM3S5jd5Jeo9qm2MhjN38w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705439;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SyTL1yJtOn9zYMKOFxOUd1AI6nsc+tqYnFQ1ig58OAo=;
	b=2AZfQ2Sx+HWdzBnc1pbrAIb/0i1bSH7slsUdSKidOCFg9QJ/1uphKy+jqXHwpy+rcwy2
	 PA8nLiB9FhqirpZd33f9LYuZFG6A2zLUZ9fvLjixArhp2u3mi6jwEA3sDYKhqy8xSoKF4
	 yEfPA4UwGmkHzksrYTQS0fDLLOHHLaNA/XLbNgcTh0D+mqsEE/QBP03xPDtwCfCT11+1W
	 FNV7aI6ypdZSexUxK47bU9n9HamKSnVDWnZcb7V+eHmh0oZCvZjy8a3wmzO9qMNZq0NZ6
	 Pmcrq2kRWuKt0eEDuCrH0jQhiymBFLEKYmwKNuRwGZsYpzEQ1poeII0L92tkyt1BBAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFbo+I0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2F9606A31F;
	Thu, 31 Dec 2026 08:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFbo+I0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555331F000DC;
	Thu, 31 Dec 2026 08:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705439;
	bh=SyTL1yJtOn9zYMKOFxOUd1AI6nsc+tqYnFQ1ig58OAo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dFbo+I0ZhhzTPGpwZnwrna7kpq9ZQvsSy/Qa3fyeiSTXYPf3l8d+qEt4YwRyisur/
	 NOIEIhokjiJUC4wXBrwI5vV8sXDhpRYS5WgCZMP4Sad4K9zFNohnkwsAGmp8kO9Uo2
	 v1Jcrr46/McAgk3pARtJEIYy+qxwZcBsfidgvrDFCHeFLs/0T3aOo9JwQ0ng0Oyq08
	 1W7lUyi7NuFJWHeL/V88L/ivGaSaedNMRX/4eCKYguYLf8mDvUq+q8PT6UgYEo17Sw
	 GdHrjDKWboXfAHETqKak/Bse1/u5L72oV/pLY0Mq0URKO8MoslhSsDWAFnHsu+Z1uK
	 QkXgFUGdCU1/Q==
Date: Thu, 31 Dec 2026 09:23:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Franco Biasin <franconbiasin@gmail.com>
Cc: Rob Herring <robh@kernel.org>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Conor Dooley <conor+dt@kernel.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Hikmah Gumelar <hikmahgumelar@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Message-ID: <20261231-crystal-electric-fulmar-4b8ffe@quoll>
References: <20261230160959.4030891-1-franconbiasin@gmail.com>
 <20261230160959.4030891-2-franconbiasin@gmail.com>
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
In-Reply-To: <20261230160959.4030891-2-franconbiasin@gmail.com>


On Wed, 30 Dec 2026 13:09:58 -0300, Franco Biasin wrote:
> Add a devicetree binding for the OmniVision OV12A10, a 12 megapixel
> 1/2.8" colour CMOS image sensor with a 4096x3072 active array. It is
> controlled over SCCB and outputs 10-bit RAW Bayer data over a 4-lane
> MIPI CSI-2 D-PHY interface. It is used as the rear camera of the Xiaomi
> Mi A2 Lite (daisy).
> 
> The sensor needs an external clock and three supplies: analogue (AVDD),
> digital I/O (DOVDD) and digital core (DVDD). It has two active low
> control pads, XSHUTDOWN and the PWDNB power-down input. Either can be
> driven by a GPIO or tied high by the board, so the reset and powerdown
> GPIOs are both optional. The Mi A2 Lite drives XSHUTDOWN from a GPIO and
> ties PWDNB high.
> 
> Signed-off-by: Franco Biasin <franconbiasin@gmail.com>
> ---
>  .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 ++++++++++++++++++
>  MAINTAINERS                                   |   6 +
>  2 files changed, 120 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




