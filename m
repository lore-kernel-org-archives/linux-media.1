Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489684;
	b=dxdOjQo8xY4W21WzLMaXcPoLkOZKBCanOo6f9kix0Ma0CkD6aA1t/6+PQndllgtYx5Fx
	 yUwl5IV0RIvJ2LHqHS6Lx2HzbEcKwZDhCQocOBcdYmxLflNomN49QD/fq015wQKUnSduQ
	 zlVENH/hI3D3fYwu0X0oCHnLuJYRDXM4aoMe0CiMxO/6ZAgi90jFZmJdT6Jih+UivNdMC
	 ZVaOb0TSmB5p7FQvRYSq4SLvYCY0ZUvC/9oNv7idedIPwzdYZ97Aybn6fLsKldNlLlYT+
	 VV5GOtAtKXSIZ2Gk5ixXoY+U6ThUc5eY96nrKmPd1WwnEXAcZombmnEECOShE4fdjkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489684;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=FG9f8UsxPhr4qZq9oQbIM3Zo3ET2nZtb52PzZ/mJTWQ=;
	b=s29qbIA+dT/kGSrsAU1IX60h5xxBzejwI4HbQIOAWuLf7Ge3GC4LsBGl89r8mzNEXdXW
	 hoUTQTi8euUcn8EkwjEWS2r+V0w05pTbWWBpyXpoLw47xjoxcQwagrkCXMe39qfOxXg0Y
	 BacZHY8mVuj80mhsvr7DPvRj5QbW3sFMlA5NTN7m8o3HlcjZvDTjxhxaGUxjN+x+Kv6wS
	 UHsnZtTzMlzOlHPTHxyOrMW/PtuexwBA6Ny2TzmDORdjXEDv28Py/iFF0D0zwWrMAT9Ip
	 CIxCRY+9/T6H0BuGKKuH0uwGm6gYrdCtPUD5DkB14KaoROFyUfx8KZeXIpBK04oke9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jT/TweGg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85B7606A31D;
	Thu, 17 Dec 2026 06:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jT/TweGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6B091F00936;
	Thu, 17 Dec 2026 06:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489684;
	bh=FG9f8UsxPhr4qZq9oQbIM3Zo3ET2nZtb52PzZ/mJTWQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=jT/TweGgcoqG0SkqSA/dRyZ8r6VbKnW0yNZ+gDrt9rbYfuCngVWPnbHJFZwSnpFy+
	 f0Iqmsl5o7CKapHhVx8Eo+hNJY5Au/Esj+xlTWffBHsbbm22neVy0/x7HOC3qF70b8
	 Jo+TtEtmmDEJq+HSwiJhYiqriasnpSxr5yF9fIzrgAV/GZpbdU/efKtpKUAbnNI1Af
	 MwU9lTA6W8xyYTOom4t5C+rD1ZXaI/mNC1dXl9RAnbchdZ7kFErs9Hec4DRWb1+bCM
	 QTt92AxJ4F70kSOOIaQ+EbWQQ2Mz7w8/EumYHF29ZK52L0srAkW/TJApM6SfxZqehb
	 AdPor0Tc9/0IQ==
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: media: renesas,r9a09g057-ivc: Add RZ/V2N
 support
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Prabhakar <prabhakar.csengg+renesas@gmail.com>, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216194727.3026064-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216194727.3026064-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Date: Thu, 17 Dec 2026 07:41:20 +0100
Message-Id: <179748968080.16237.13195191829693289124.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 19:47 +0000, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> The IVC block on the RZ/V2N SoC is identical to one found on the RZ/V2H(P)
> SoC. Add a compatible string for RZ/V2N.
> 
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> ---
> V2H and V2N SoCs have Mali-C55 ISP 9000043.31032022.0
> ---
>  .../devicetree/bindings/media/renesas,r9a09g057-ivc.yaml   | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
> index 75ecb47422b2..a56c88d09d8c 100644
> --- a/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,r9a09g057-ivc.yaml
> @@ -15,7 +15,12 @@ description:

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
