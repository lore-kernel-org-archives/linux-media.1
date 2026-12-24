Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109869;
	b=gPCV4qaGIYFF/+y/e4bTHrtiRMp9M1bLcadt4Ua/fj0+jK627kEdbq+er5lt2JD2awK9
	 1MijcqjwsZ2X7gO1rsusbC0Z0gxdIDdQPbUHbaORhautXdijshAyTAQjdCEuWS+mbZWmY
	 KEy3CBpYIHQM6su6RU1pzLnWqCNh6lWX4P+trsy/T9encxE6uTv+EdZA8WRUQXEdWlciO
	 XITVjlVCcyWNvJZxvD2kvyIdnZMONX/f3SeNhCjVBB3I+yCMX2cm9h56yGR7qeUG7We+j
	 uX0q8jEZzW2ZlJbp8uRJeQ2D5WZFSHNNOy04E34G7ZXuzvuSAq+oKGmJeblPjcUGM1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109869;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O+e3Y0HeOBl+gCBrrkVs8KrLVOTZCpOQy9sYPh5zVp8=;
	b=jmtDB6o8XYVvXXXHNzteklkcUC/I1Ox2tZjAhUdpfnlsk4GWaLFps/cjhlN27JKUSUlJ
	 WOkQrKST0EH2z1W6SmlX+o0eavtkfkOfhPYNQBdm2b9snoLvLp9CMORfYW89sqHKkNDzI
	 i7lDhC7ssD1ctQ1HD0l5gNu1InXtasBKMD3rVEBAAQcrNrw3F/1eCpi0hTli2Nn1DlaEu
	 zbYRJ0wmQZHbbjwDDJSPbW5cNca8icnA4SHPTk7hXGoQdF8mVdAfmdeaK+S0opGu0SwnV
	 xUWS67F6B0YmOGNGwEatvV0QdiFl//8xSdJvCpGOWog7/dvwNH0GTqwnTKWqgOD0/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk46H1Rd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C29606A31A;
	Thu, 24 Dec 2026 10:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk46H1Rd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CFE61F000D9;
	Thu, 24 Dec 2026 10:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109869;
	bh=O+e3Y0HeOBl+gCBrrkVs8KrLVOTZCpOQy9sYPh5zVp8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uk46H1RdPbRLTuhvRsMvpUOvYepW+xJI/uR9fG7IEWLY1GXXf+ecTkUubk27P0q3K
	 e84D+3gVMULfo1QSUwOFKvYHc4O+suWs0a6Ib4HEizTtcFdLKfmy7cz+vwXOHdCmOm
	 HygjA3GWJobB5xqGSm8Rr+O28Paw9x8LnjrErBrD2FeOXsXqbDx1EnLe+Y+/3KG+jZ
	 if00+bzz2D/3sPwg1GHrNcaYrbSX+6zbgyKhSxhQmavJnU4G/rOuEVLdiYGhGB3sOE
	 Dp6YuqQZYPm+Hhl3pKgyGmY+lLARQqyGnpQ3RedP2n3Tr/U7CbudrlXBrceXz5zffh
	 RgS5lTl/HURkg==
Date: Thu, 24 Dec 2026 11:57:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Franco Biasin <franconbiasin@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Franco Biasin <franconbiasin+kernel@gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Message-ID: <20261224-free-pronghorn-of-sorcery-529513@quoll>
References: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
 <20261223173139.3673586-2-franconbiasin+kernel@gmail.com>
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
In-Reply-To: <20261223173139.3673586-2-franconbiasin+kernel@gmail.com>

On Wed, Dec 23, 2026 at 02:31:38PM -0300, Franco Biasin wrote:
> Add a devicetree binding for the OmniVision OV12A10, a 12 megapixel
> 1/2.8" colour CMOS image sensor with a 4096x3072 active array. It is
> controlled over SCCB and outputs 10-bit RAW Bayer data over a 4-lane
> MIPI CSI-2 D-PHY interface. It is used as the rear camera of the Xiaomi
> Mi A2 Lite (daisy).
> 
> The sensor needs an external clock, a reset (XSHUTDOWN) GPIO and three
> supplies: analogue (AVDD), digital I/O (DOVDD) and digital core (DVDD).
> 
> Signed-off-by: Franco Biasin <franconbiasin+kernel@gmail.com>

Please use consistent identity. Git does not even create such mixups by
default, unless you do some unusual steps or changes mid-flight, but
then you are responsible to fix them.

> ---
>  .../bindings/media/i2c/ovti,ov12a10.yaml      | 109 ++++++++++++++++++
>  MAINTAINERS                                   |   7 ++
>  2 files changed, 116 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
> 

...

> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        camera@10 {
> +            compatible = "ovti,ov12a10";
> +            reg = <0x10>;
> +            clocks = <&camera_clk 0>;
> +            assigned-clocks = <&camera_clk 0>;
> +            assigned-clock-rates = <24000000>;
> +            reset-gpios = <&gpio1 33 GPIO_ACTIVE_LOW>;
> +            avdd-supply = <&vreg_2p8>;
> +            dovdd-supply = <&vreg_1p8>;
> +            dvdd-supply = <&vreg_1p1>;
> +            orientation = <1>;
> +            rotation = <270>;
> +            lens-focus = <&vcm>;
> +
> +            port {
> +                endpoint {
> +                    data-lanes = <1 2 3 4>;
> +                    link-frequencies = /bits/ 64 <560000000>;
> +                    remote-endpoint = <&csiphy0_ep>;
> +                };
> +            };
> +        };
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba4249428e52..1279dcbad463 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20689,6 +20689,13 @@ S:	Maintained
>  F:	drivers/media/i2c/ov08x40.c
>  F:	Documentation/devicetree/bindings/media/i2c/ovti,ov08x40.yaml
>  
> +OMNIVISION OV12A10 SENSOR DRIVER
> +M:	Franco Biasin <franconbiasin+kernel@gmail.com>
> +L:	linux-media@vger.kernel.org
> +S:	Maintained
> +T:	git git://linuxtv.org/media.git

Drop, unless you have commit rights there.

> +F:	Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
> +
>  OMNIVISION OV13858 SENSOR DRIVER
>  M:	Sakari Ailus <sakari.ailus@linux.intel.com>
>  L:	linux-media@vger.kernel.org
> -- 
> 2.56.1
> 
