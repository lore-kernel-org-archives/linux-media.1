Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421783;
	b=caO+s+6qdxL+v2P/BnQ17zf/UW7T/K9fPQ5ruk9uiHBTjm95oWKzuBZxqXgwzeu9LRay
	 Ina3rua85S/UP7T4Yhr8k/2xbq73N+5WeTtRbwlH3Q2YjAJQKacnhAlarj0LG/QvwFb+O
	 fw1AXoL1L3Bq9oGTl2bXPpB+25hZ602kI0LICk98ZXJIffbvSW0aXrb4zv7gnqyhvG0iA
	 oTr+IzEIZTSkIkuhj/vrRxG91rZHwKKLExK3Hc8c/GmXUaubMBMP5bkTucd363qL18yA9
	 xJyD8nHkxL7/DD4H+bHB2DptY6LOtT1xwTpR51PUqWW713hcowWzqUSszsLsYgNcxkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
	b=O0nB5700fCuJpH5uj054oUgpf0fZLYJWAQS2BW1cI49Q7RwoqHG2CZHBRqdahm9NB6eQ
	 j3RCBTxS/qTRBpgwR690Kf9Ve35IFJOQCOAB3JU6KHc5bELMd/CR6sJaV7XD+KKJw2k5a
	 kTHeU5arYf4mmApJ3QB7UW5bj1Ln7mb0VIi7JzAHMtTCD/Wg110PodMYHNzmj6kN0tt4Z
	 oXHnaWAZD7YYXSWcpSe55Oeg3c+xSyTT1OuT8JdWkac5RuSaiSv33hwleEzGclbEtUxn/
	 Taw/oVm+8d+CAkzVElYTzoP5Xw7V2F33rBLJuMTgfwuFRaSJgQp+JwBj8d9+Smoeo9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWeGPDqo;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05994606A32D
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 01:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05994606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWeGPDqo
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2081349b3a.3
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 17:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421782; x=1799026582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=fWeGPDqokG2G7Htptkmx53F9vyYjj4EcSLPtPY0ZsDN/ieLGSco5Xuff9loVcep9X4
         ycF9qEGepxHO+cf9zpYESBFaXcGGqx8pYkzDjODm41rQ/8QgY5r8WoOJv4+3utEedsdk
         ae+nhzma3z5q2j7BdaKsf6t4g895Dj4OTkbw2m7oY3/idiq738XjhAWToTJ4ULAdQpC4
         JM1B/OcF7Ok0sd5chCU8CzOuKyPqVv+jpfxSQUd9w0YLk+vgLKHhhIqEawZcZXLwT3gU
         ocl9nkWbuW3tsjCG6KQHzlMRzQxpDTw6z+TCu8eQtBVYD1q3lVtkFZBN8wtA6yFDLZfS
         +iNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421782; x=1799026582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=xHjvjE886INbOBfmLJ0LDHbNZbsoadAaPyXHEL+32i4eBK9j2YxsfpCLjNrkDX5y0Y
         4PaBjmY7q4w5uA2rP/x1CeBw8/y1pOfGJy/BU+X3kORBqMMNpgxbzdAI2siSG3dXd9L2
         v+8DhJ+BdKRFCtE35gTHpXDkILU44yXpBAHOHkvoGw+x6Pr2rCSS5QLoS8lNCU1XlZfH
         D0IqQ1wvJmdJ8KkhTX37Wft9Rr4hWspz4q9UF/9EUaZQwQQqb50fZKYyqIDeZ6U44C4m
         AD3szfYk3VQ94wXkw4owIEX2MKJfi8qkzyAgMMy2THewO12+wt6qXA3B22u/Qb+lHYpH
         eBRA==
X-Forwarded-Encrypted: i=1; AL+hErG9eoiuTQid9RWlddJ5ivFiF16AEGCDv0KemFMtjD5tSHtdKXHqZ9Z+yAMe4A7kgny3Te2z23SnjmRBUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uECPqej7v0+BMQtNlmWUBOf85jr6Pt08ZLZutVK59MHofFTCRhM
	tK2B6+w5jse5itdb1vAhLS+DRwYRwukLQVCRE8WGfFuMFBOfsS4HDd/Q
X-Gm-Gg: AZFdTZex7bExd0RdTNssOokryS8Qx/DpY6ZVC1BjxtRPQGjH7K6BPv9RXDCrn7/0KbD
	HcDa2E9mVa5zi4XA8NEgteLRyRK8klgecbUXM3w39PxZvuq0lF/6M4CE672JF6k6mKP/MW4PjnC
	gfGHT6mjJer3scA4gIVq6K/aMWf8Qabdd2Ra3fjT46wNG/udcfieFYNIZb7+OL6tTmPut3qLi7Q
	x3+9QT0lWqcGQNbOH32K44m3eqKJL2vhyCR5FR0vvVztU2Z/OXXXLWeJ/j6SMFge6pPOnKTOUKT
	rbwSnw18yzlAQBrU5FHfI+uQRgH5mzNNew2+tz+WeWoGXfvuEMoWSTYyYBIIZmty5XvBmcC9i6J
	eXoKyvlcw9z4ZD81xfM1qgwR/3Gy5JCSciklsIUB4BecixAaH6xPpeEqcUZTLCiDE6H7MZIklcA
	fxEoAHdr3w6iSsFgk2bMgBj99LPLHfuWqkvQ+AUCijXYb8idcQXl3srSmt4GXsXS7aQ02NlnPwx
	fUUtyvM+UHSL5EzlQQzG9eHCN6WAcXX5d2q9Qj8YS7lIN36E8bi8cx0OPzI3+/wRfkvsncqH0YQ
	DUxDDdLgbcKu1KmAnd/2f3ikcij0pQKCGxY6xZwTSIYNzoC2
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr15159721b3a.52.1798421782301;
        Sun, 27 Dec 2026 17:36:22 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm18818315b3a.47.2026.12.27.17.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:36:21 -0800 (PST)
Date: Mon, 28 Dec 2026 09:35:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
Message-ID: <azG8XqWf0WR9D-B_@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:58AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
> streams from the two CSI-2 MACs and writes RAW frames to memory.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
>  1 file changed, 101 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> new file mode 100644
> index 000000000000..bdafd7707c88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> @@ -0,0 +1,101 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 Image Signal Processing Unit
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-isp
> +
> +  reg:
> +    maxItems: 1
> +

NAK on this binding and patch 5 too, the same reason for the requirement
to split the device into small, maintainable device. Submitting vendor
design directly is not accepted as it can be maintained across different
sophgo IPs.

Regards,
Inochi

> +  clocks:
> +    maxItems: 4
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: raw
> +      - const: top
> +      - const: cfg
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 0.
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 1.
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    isp@a000000 {
> +        compatible = "sophgo,sg2000-isp";
> +        reg = <0x0a000000 0x80000>;
> +        clocks = <&clk CLK_SRC_VIP_SYS_0>,
> +                 <&clk CLK_RAW_VIP>,
> +                 <&clk CLK_ISP_TOP_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "raw", "top", "cfg";
> +        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
> +        resets = <&rst 6>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out0>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 
