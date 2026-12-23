Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015091;
	b=Syn8zVODMfZ2TJ8VAqzNm+21IYzw3UItD11Vh3Q87sRLo80qZbGSf0gwHbUs3SclHLEq
	 DnObw003mOqK678gfKkaICzF03AoJpxr+14hom9RvE40ud7MAh+nfXh78bi5kQkGvIZCV
	 OdN/sHwimS9obihVwafhpEEw+abHSGSMa/CIjot/Rnv2EM5EuQx2igrJfKNh84V5NN7PK
	 GE36Nja4bCemZs3XHVvnsJ3/wr2xHhREgoUzF8Uoenl0CgxaUX9MYEqguUAjbiAYYclx/
	 nQJ87Q/x+nW3ihdpFcK4mK4vm8pBaXxu5mNPgZTYs5G4sEKlURIpWV3kCxlrv4dJ+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015091;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WcVMg09AiB0/kT9+GjmQu0buC/owc5Nh2MSnbGI7d8A=;
	b=GBCDN0p/AIyAmLT3aJLuPGpBPMEwtgnsgZe7v50d0Dl/lfNPoIRGB5CbJXPy63Qf14aW
	 L/3/MBsvOvM/EqF3hv1wccYpuoQDS02DUvGPuXLu1/yl628P4YFBoFZ2QoPCh2E8GfqAW
	 I2g5cY0qgM8IJB7g9QRRlnZFHMPykFrHU9jjU67gb4c8xkDcrLYtvpJqkn3h/jDlTt7mG
	 c9s4dKuvy6gYLMqOd9EYjKAZJnbsHpHeQEVA6LDXJQ1PUfoNfkdPe4IEp54KEtLv4QeAf
	 Qhezfc5knHUSuLGqXAQE9q82bgJLH4M0QCT5H/gmRkpDZMCICxNhNih+aUhGrSqgxFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke0LGURO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317A3606A31A;
	Wed, 23 Dec 2026 08:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke0LGURO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125701F000D9;
	Wed, 23 Dec 2026 08:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015090;
	bh=WcVMg09AiB0/kT9+GjmQu0buC/owc5Nh2MSnbGI7d8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ke0LGURO72qan9pS9UG1UVz5bFZ46wNLbc5GLfZrgEP2IdQYWM9htLRp4/QUH/Q0j
	 Fb7T+qDXS6mBTZESGPXWVWbUBc61ceBV8AJizeprLdkyEHiFkxOszg/cFYahU3935X
	 OOjle6lKBYJFLWiZbAloLcEsC1dMP1L3bTg04G6bL2QcLdLj9ooFOhtuFnU2XjOgR6
	 fgE3C2RmuUvyQk+9Lj9zh6AleuHUwtqbdSX1QT+QJHFN5tt1Y1pupaW+ElIcOsF8se
	 WBmxEP8I7Sr9YNm+XzySwoIZlxIdQy2RETHjdcWQ/xvrE6esqZ/qFHK7IImg5dx3tj
	 LRl+i6nbYRKsQ==
Date: Wed, 23 Dec 2026 09:38:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Bin Liu <bin.liu@mediatek.com>, 
	kyrie wu <kyrie.wu@mediatek.corp-partner.google.com>, Hans Verkuil <hverkuil@kernel.org>, 
	irui wang <irui.wang@mediatek.com>, Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v21 09/13] dt-bindings: mfd: syscon: Add MT8196 JPEG SMMU
 compatible
Message-ID: <20261223-calm-hereford-calf-e2a1c9@quoll>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-10-kyrie.wu@mediatek.com>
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
In-Reply-To: <20261222074704.2813744-10-kyrie.wu@mediatek.com>

On Tue, Dec 22, 2026 at 03:46:59PM +0800, Kyrie Wu wrote:
> Add the MT8196 JPEG SMMU configuration compatible to the common syscon
> binding. JPEG decoder and encoder cores use this shared register block
> to configure their SMMU stream IDs through its GUSER_ID fields.
> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  MAINTAINERS                                       | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
> index 80ff0e1ca..cd22af4d4 100644
> --- a/Documentation/devicetree/bindings/mfd/syscon.yaml
> +++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
> @@ -91,6 +91,7 @@ properties:
>                - mediatek,mt8135-pctl-a-syscfg
>                - mediatek,mt8135-pctl-b-syscfg
>                - mediatek,mt8173-pctl-a-syscfg
> +              - mediatek,mt8196-jpeg-smmu

smmu/iommu is not a syscon.

Best regards,
Krzysztof

