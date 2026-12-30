Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626871;
	b=lcePWHcbS5QIoM+/JMwNdvwhNgoYOUjL8tkJp4+yIWvoGH3yyLw40m/52S4YnPhkpkwm
	 wSBZNNVCUYmiPkre70UQ8sP/vR2sCVU/hYitcsv0YkSUFywOxoDFp6TjVIxtKYrGBks0Q
	 pefMIaAnxgpz0eZn20WdgWH7oYblypJCPMASEyqHYUeL8aQpzzErQP+SDE5xACLQbzfxw
	 1FdJc/I2cQDNNhLVbI+pgjYFVXAu+j8XheyEG4bZLXRqfFoxzB1iEZgA2Wu+IBQThokSP
	 fVvnTIq67R0B6VJdzh4w+mU4X9VLu63uFLpCKEvkSKKcwKJpKc7MKkPtTPay8ukLgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626871;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lUnYtkPE56c+g8yyhx7Y3n7gOgFKI2W+zflhg7ucJSM=;
	b=XJolE0/yMLkFsQdKR8xnFymSHRAgV/WrS/nUaTSSmLaQqJ8ALRE1ldQKuXZ6M+rxQiTr
	 QlS+VuOpj+F8UU1uO94XHErkxzvJwpc5s97eWwrID6QHSj4KevC9I9PF9nMqqqb5W/ztZ
	 7fM7d665K7UMUODeIr1E8QTMAi70HLy1tXsKl9eUH7BtqVKaZi4D+L6NkYknenFaW72Kj
	 RkctYABdjwp5ss8iIUTJpF0ecDxoBHFs+wucyh6moYEfafJCuKOcadv2AreD2pCVzkvRz
	 5StMcopwGz+cpTysQNVEW7pUQ+cAnug4+o9i/uecXKYkM12c48XNWDMmCgwKUv18emw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSNxmjdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA3F606A31F;
	Wed, 30 Dec 2026 10:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSNxmjdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974D11F000D9;
	Wed, 30 Dec 2026 10:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626871;
	bh=lUnYtkPE56c+g8yyhx7Y3n7gOgFKI2W+zflhg7ucJSM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RSNxmjdVPuFDjROJ90Pk7alS+24AwIpBTKntuMG3r55JJ3yutUrGQzoaP6eK5XnQv
	 Evyp8URu/N6rp1Jz1tKPD39ZEPpuwcqQcAIkfjOyfejleQlKnrVpQe3uCuA79BOa2B
	 rIgAnHZtyi+q0CYGKI3tm2ROlDahWfjI4iHIS7YqumFpfG8PbPm9Q8j3WkE5Cl0YTc
	 lB5q92EBxkywmhrxHTLWGmcuwVczDZLOg7gKgesD8AsTRIVb7/koos+ima5O/d2Wha
	 8Zzn7aYvg7G2DpVEfzVxpZLI0zY9lMv64X+LP7TQ4iK2BMu/vn8c0y8hINblwPWlAX
	 D2cMI61wMF61A==
Date: Wed, 30 Dec 2026 11:34:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Suraj Sonawane <surajsonawane0215@gmail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH 2/3] dt-bindings: media: i2c: Add SmartSens SC2336 image
 sensor
Message-ID: <20261230-lemming-of-improbable-security-6addaa@quoll>
References: <20261228191001.19030-1-surajsonawane0215@gmail.com>
 <20261228191001.19030-3-surajsonawane0215@gmail.com>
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
In-Reply-To: <20261228191001.19030-3-surajsonawane0215@gmail.com>

On Tue, Dec 29, 2026 at 12:40:00AM +0530, Suraj Sonawane wrote:
> +  reset-gpios:
> +    maxItems: 1
> +    description: GPIO connected to the RESETB pin of the sensor.

Just "RESETB pin of the sensor." or better "Active low RESETB pin."

> +
> +  powerdown-gpios:
> +    maxItems: 1
> +    description: GPIO connected to the PWDN pin of the sensor.

Same here

> +
> +  port:
> +    $ref: /schemas/graph.yaml#/$defs/port-base
> +    additionalProperties: false
> +
> +    properties:
> +      endpoint:
> +        $ref: /schemas/media/video-interfaces.yaml#
> +        unevaluatedProperties: false
> +
> +        properties:
> +          data-lanes:
> +            items:
> +              - const: 1
> +              - const: 2
> +
> +          link-frequencies: true

Drop this one

> +
> +        required:
> +          - data-lanes
> +          - link-frequencies
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - avdd-supply
> +  - dovdd-supply
> +  - dvdd-supply
> +  - port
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
> +        camera-sensor@30 {
> +            compatible = "smartsens,sc2336";
> +            reg = <0x30>;
> +            clocks = <&cam_mclk>;
> +            avdd-supply = <&vreg_2v8>;
> +            dovdd-supply = <&vreg_1v8>;
> +            dvdd-supply = <&vreg_1v2>;
> +            reset-gpios = <&gpio1 5 GPIO_ACTIVE_LOW>;
> +            powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_LOW>;
> +            orientation = <0>;
> +            rotation = <0>;
> +
> +            port {
> +                endpoint {
> +                    remote-endpoint = <&mipi_csi_in>;
> +                    data-lanes = <1 2>;
> +                    link-frequencies = /bits/ 64 <202500000>;
> +                };
> +            };
> +        };
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba4249428e52..fa25a0e39bfe 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -25882,6 +25882,13 @@ T:	git https://github.com/cschaufler/smack-next.git
>  F:	Documentation/admin-guide/LSM/Smack.rst
>  F:	security/smack/
>  
> +SMARTSENS SC2336 SENSOR DRIVER
> +M:	Suraj Sonawane <surajsonawane0215@gmail.com>
> +L:	linux-media@vger.kernel.org
> +S:	Maintained
> +T:	git git://linuxtv.org/media.git

Drop git tree, unless you have commit rights there.

With these:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

