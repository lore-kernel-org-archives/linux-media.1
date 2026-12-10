Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892704;
	b=QKPcv33C50CXvCnPDiLqwNKyqWrxATWJLvFsiMjdV4Ihi3v7sFTO7RgbA38gm/cYnjrC
	 ILhwQeXQNMMeiEFM8MSD8rEamHVJXY6kTumULhY3HlcBIUGXzY0n7dJfcIIDDyA279Hjf
	 2q0QUPBY4+a/7Dd9vpPIsNK38aigYSekt1JTQhgTmvxVeYkfwmFrLxjzMQdH/1r5qAQC5
	 /ZhTeinpBkrqJqvcpfCEE8JUhMLqMuCgs8n6cZTOYVgw/knk77KBrmy5PsrH+4PQaVK2z
	 9GjPIdfZwdNRjw/kCHVSQN2pRdMRhUKlSf7kz9hfZm+SAw9OHsn4c6Tjj/g2F7bYCiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892704;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eo6at9RbPB7pPFH+f92guY0OzA+KjynwJbPvxrCX044=;
	b=aHbfN7pSmJjV91gxbC9dEgSf+0YXVVZHgSWpL2+rludKhwEmWknPINJns8lx5gEieQDf
	 mmsj8tmmNcneV2nHACLVaDy8XH+oMNQWhH2p5RVzgieHRsf2nZT6Id7HWjzJXJNOskrCu
	 5f68a5nmN4gST4/OoZVDE/WD2tts+sh/muNqOC5kkpxMKryT++XBhcMJCNik4iEJyt80v
	 aImqoohT8UOACfhlflSRayVAefzchcTVRYFojuJnXZDpnTFzVtK9qhXmYSn9oB331q4zR
	 1pUrPP+xqTrKf4wni1CmxKe8uJuXJx9JakDlHVPgzByhwGlaoq9fQAR3gEVkOKe30jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G77XQpbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF05606A31A;
	Thu, 10 Dec 2026 08:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G77XQpbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791FB1F00936;
	Thu, 10 Dec 2026 08:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892704;
	bh=eo6at9RbPB7pPFH+f92guY0OzA+KjynwJbPvxrCX044=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G77XQpbR5iCQnbdcm8pLEMNM9szmFOQLSKQdlJ6fLDojIzWlrRyBBUo1AMh8ryIta
	 m5jjYe+5/duKxAezwI9wogKGN+1f7IWKB/uQh/zJpEQSeOMqUv0OguLwlLeVdg4yk5
	 iqJcm8uVI8IUmN2IGROUdlDDBY3/nebmMUEe0prqkH3GNN7ytMfPfRElhv5dg/128p
	 gjgs7O0UmJHBvW7CLJu6A/uqzr2OAwUPnTGHZwupeLbKCcX3BWYfAQU7Tkcq+hA97t
	 z7YkNeY1YsKk4yHUSMb9aDeyt7QJk5sdCpaGiHltAAQYxY9GeFQZcQoQY4LNcko0ij
	 kfXHSS/OY4iaw==
Date: Thu, 10 Dec 2026 09:51:40 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Charvi Mehta <charvi.mehta@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rathinavel Sankaralingam <rath.sankaralingam@arm.com>, 
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: Re: [PATCH v2 01/27] dt-bindings: media: add Arm Mali-V76 VPU
Message-ID: <20261210-furry-aardwolf-of-reputation-4fdde4@quoll>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-2-charvi.mehta@arm.com>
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
In-Reply-To: <20261208175752.2626037-2-charvi.mehta@arm.com>

On Tue, Dec 08, 2026 at 05:57:14PM +0000, Charvi Mehta wrote:
> Add devicetree binding for the Arm Mali-V76 video processing unit,
> a hardware accelerator for video encoding and decoding.
> 
> Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>

Why isn't this sent with b4? Such huge patchset and still no b4? OK,
your call, but then why no lore links to previous versions?

> ---
>  .../bindings/media/arm,mali-v76.yaml          | 70 +++++++++++++++++++
>  1 file changed, 70 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/arm,mali-v76.yaml
> 
> diff --git a/Documentation/devicetree/bindings/media/arm,mali-v76.yaml b/Documentation/devicetree/bindings/media/arm,mali-v76.yaml
> new file mode 100644
> index 0000000000000..2ac4934ddaf4d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/arm,mali-v76.yaml
> @@ -0,0 +1,70 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/arm,mali-v76.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ARM Mali-V76 Video Processing Unit
> +
> +maintainers:
> +  - Charvi Mehta <charvi.mehta@arm.com>
> +
> +description:
> +  The ARM Mali-V76 VPU is a hardware accelerator for video encoding and
> +  decoding present on ARM platforms.
> +
> +properties:
> +  compatible:
> +    const: arm,mali-v76

Same comments as for most of recent of Arm IP blocks. This cannot be
used alone.

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: VPU core clock
> +
> +  clock-names:
> +    items:
> +      - const: core

Drop names, pointless if it is "core".

> +
> +  resets:
> +    description:
> +      Optional VPU warm reset control. Platforms without this control must

What platforms exactly? You have only one platform, so how can it be
without this control?

> +      ensure that the VPU is released from external reset before the driver
> +      accesses it. The driver performs initialization and recovery resets
> +      through the VPU's software reset register.
> +    items:
> +      - description: VPU warm reset
> +
> +  reset-names:
> +    items:
> +      - const: warm
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +
> +dependencies:
> +  resets: [ reset-names ]
> +  reset-names: [ resets ]

Why?

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    mali_v76: video-codec@6f030000 {

Drop unused label

> +        compatible = "arm,mali-v76";
> +        reg = <0x6f030000 0x300>;
> +        interrupts = <GIC_SPI 168 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks = <&clock 0>;
> +        clock-names = "core";

Make example complete

Best regards,
Krzysztof

