Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626922;
	b=ZbpgCAGSvTMUM+KQN+w9pYGTjngnH3vfcaxx1qBsevYnmzYeW1ZF3mnffX6vqRkN3Yrx
	 hXhAP67UmwV7taetOUI70hnkcfAORlXt1aDfzLz5SJ409mW6iRgu67AkQj/5QBENvy9kw
	 vd4YlL0GpOOV8jbVYG7/osDbPy3/3+17eOHs2bNU9CROH2bajWgTTn/byxoNuhvKUVfuV
	 RyHT8/vagF4H+MZem0m5so0m5wBNvgCJJ/+XHLFct0whUicL+6RGzDjLDMNLOxIAXD3OI
	 zBzgyrN1xv7bELmY5ykiD/f1oLsVkfEyn98CaZPgvSmv+RZIl7e000JI09SkcCbsuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626922;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MdScEtPMbSnJF9qNMr4+nuNE6ARkziH1W3DFYKWWO7Y=;
	b=kt/mmY4dDDC3MaF3N7dnGOLEz/NOonzodR4Y1gMII/IG+4fyvS97jNVLTNR9gJYAZHJa
	 cmkfL97JpBc4kG944nAeEjjYEHHlSuSvjZ7dA1R2xxToahqPhiyReOl27nM2dxdyFG+AM
	 cLk93Zc3BlOSD4tBi9bZ8/Vy+OTkAslpePfkplB4OPciustztBERq4FfnMh/C1KrnQ1Yv
	 FSN9TyqZSGtCIZ2NdeknYThCmGRhSOqfGo0yMJTCUlLL15F8tEyL6n/o2SUE4qkS33E2b
	 PKvWcrgAvK5yB34Z/QqjQAt6KlE5392UN6DWwJ330X77hWl7IVRKCqwT84FvUxaexUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9XBOalm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE23606A686;
	Wed, 30 Dec 2026 10:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9XBOalm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C30011F000DD;
	Wed, 30 Dec 2026 10:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626921;
	bh=MdScEtPMbSnJF9qNMr4+nuNE6ARkziH1W3DFYKWWO7Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g9XBOalmpN4DQmKrqz7swm6SdPcXUnmfWJ0bor1zhC6ysv6HHzbItRRJEWYQrC4kh
	 FVmpN+tb1DMkcyXlzsvBKpHiwEgpD7dj7r26m8FxlNVWjTE5GoPV3G3Kq8qya0PSC2
	 KfW/kXMeeVp/IofiDDtUDOaXxFyjWObWrkcEERUsW3jQuPN2FppbA8sNWicmuPYklK
	 RlwUIVtVNd0LrSaDRuABrg/B8oGyW1UBvO4At4NEFKATCGvZAW8gytMPkgANTFJbB8
	 MV3BF48MOrI2Qet1mL52sgD2qM2Uwl0KRTzbuCaIMcjm1Jr4IVMhgZzIMaZBpY5xZz
	 liTdYkaZ5MRwg==
Date: Wed, 30 Dec 2026 11:35:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Suraj Sonawane <surajsonawane0215@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH 3/3] media: i2c: Add SmartSens SC2336 image sensor driver
Message-ID: <20261230-delightful-roadrunner-from-valhalla-a03ba4@quoll>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
 <20261228191001.19030-4-surajsonawane0215@gmail.com>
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
In-Reply-To: <20261228191001.19030-4-surajsonawane0215@gmail.com>

On Tue, Dec 29, 2026 at 12:40:01AM +0530, Suraj Sonawane wrote:
> Add a V4L2 subdevice driver for the SmartSens SC2336, a 2 megapixel
> CMOS image sensor with a 2-lane MIPI CSI-2 interface.
> 
> The driver supports:
>  - 1920x1080 at 30 fps, 10-bit RAW Bayer (SBGGR10)
>  - 2 data lanes at 405 Mbps per lane, from a 24 MHz input clock
>  - exposure, analogue gain, digital gain and vertical blanking controls
>  - horizontal and vertical flip
>  - test pattern
>  - runtime PM with optional reset and powerdown GPIOs
> 
> The driver is based on the Rockchip BSP sc2336 driver. Starting from a
> version of that driver ported to and tested on an i.MX8MM board, rework
> it for current mainline APIs, using the CCI register helpers, the subdev
> active state and the enable_streams and disable_streams operations. The
> register settings are unchanged from the Rockchip driver.
> 

Feedback from Sashiko looks reasonable, please address it.

Best regards,
Krzysztof

