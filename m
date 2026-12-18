Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584497;
	b=oNoKdE8780Z0BLp/N9EVyqXDCmyomsfux8CCTFcPbx9BCq2vizXiRuF8qRSE8VC9rvLM
	 ArM0+OLqjCYF01hJuCqICyJ5AS7wbtzfuRIFKiTzluTI5rQeRhUOe8inKQCuILiR9TZal
	 BJ+1OAHx5aZD9c8FiM8p6D6tRmZlJYt3VPSzZdmibexILwKnq82wg19ObQdXBuQxXoIPB
	 +o2w8VcteY6c57D2dk9itCK8lG0EST0Q/pNoSBcZ/CaIlkUYhCM+MYf9ffMHmEzv2/JoF
	 6V1btSDRDd55zkFf604ygMnDxDdrjr31kkTKM5gCyFijJNTcn1gO+4iXo42qLhzIG9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584497;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W3oDPa+uNajTAirsUUIPMsEHRkc82OejJkj0U5x0Qzs=;
	b=HXqE15fGi7Ae1mIlplLGhhevJJo74r0EUg/SxdUi7moS3hneRk2bhZbgDA3bptBW+DSD
	 6xgM+qKfH1rfrbRzATUSaSJsksNzHLdrWCCs2eDVuGEJZe9pwvrJ7a/sIZF4mNacR3QDL
	 /hZgcZouuvRL5wnE5SwQmV0HQZ0DtGU6Cs7i9UF7vhYTgMfBFLhXm2nUTsproA9E7UtHk
	 DGWKQmXhhy4fs5xHZeH9/440NPXPefk7ysvum1QRt6vJ7xwpIMkfmrr+YCr1cnqtbIJmf
	 +P4Tk+C6oVqIVjfRvPNhxVphI6LCOmRgytP5YUkrN3uDcfjM7nYE5+jPMfuv01Ow5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsqgYRyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CB1606A32D;
	Fri, 18 Dec 2026 09:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsqgYRyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2EF81F000D9;
	Fri, 18 Dec 2026 09:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584496;
	bh=W3oDPa+uNajTAirsUUIPMsEHRkc82OejJkj0U5x0Qzs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GsqgYRyqCuuD/4p6BM54OTmj2UJTmp5EVp7yPGVXBTpo3VUjPMqn3wAr4Me8wt1Jb
	 yby3ScCkMLqaxVF5OtEK1YdO0RZ3uIEWmXBAPt+uSgJq9Qdw9BB8bJ+vPIo9wMtVPt
	 XtOITlxs1NRdrfsLBdsDXSbUn3OaaHOFFialq7HPvXV26KVo485AhqwZnYx0/mK7lp
	 I1BjuLOnoU0ba6H++tpXgiGF1ZQi3fXGI+XpL2qipnghKKIlI75xkq9nJ2tluLmYlJ
	 K7sD/ScKmIcgTdzMlc+azmsoW9crFCxq+9g/+Tx2las69Y8OcLE+SJMuLp4YmQkWOu
	 e7hcVT2Kn1q9g==
Date: Fri, 18 Dec 2026 10:01:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, dan.scally@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 02/23] media: dt-bindings: Add Arm Mali-C720 ISP
Message-ID: <20261218-cautious-screeching-serval-126ee5@quoll>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
 <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>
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
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>

On Tue, Dec 15, 2026 at 01:26:10PM +0000, Anthony McGivern wrote:
> From: Anthony McGivern <Anthony.McGivern@arm.com>
> 
> Add the device tree binding for the Arm Mali-C720 Image Signal
> Processor.
> 
> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
> ---
>  .../devicetree/bindings/media/arm,mali-c720.yaml   | 137 +++++++++++++++++++++
>  1 file changed, 137 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/arm,mali-c720.yaml b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
> new file mode 100644
> index 0000000000000000000000000000000000000000..8cfc728f534a9aa7c2d01efa1e9119c1845bfdd9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
> @@ -0,0 +1,137 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/arm,mali-c720.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ARM Mali-C720 Image Signal Processor
> +
> +maintainers:
> +  - Anthony McGivern <anthony.mcgivern@arm.com>
> +
> +properties:
> +  compatible:
> +    const: arm,mali-c720
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    description: |
> +      ISP main and fault interrupts. The fault interrupt is used for safety
> +      applications and may be omitted if it is not connected by the integration.
> +    minItems: 1

Same comments as last time. Your compatible does not indicate different
implementations possible (e.g. per SoC), so I assume this is a
standalone device and have this fixed.

Best regards,
Krzysztof

