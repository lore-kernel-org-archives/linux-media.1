Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015205;
	b=VsAzrt37551Fhh+tntbi1UYEPzOv7evJXC0yt0fVwnVmB4pr5neQDv26UjcXNd3+VvqD
	 aJyDy7rlnKRTaQGJgfuTlU4S7sop7kwQF2/ncVnqo17f3EVTX0BK0VD0FyynWczbscjvL
	 xyt7rWC+5wjYQvjMQ4dxcEqC12v/EZs+gipWlPNHMRd7irEUOqHO6DCqzCeCCXD5vYA5I
	 i1ANeVOb1GxCC+ao/75cARYClIg4k/QZE+CKaIhCr1v47awPdnhW4Mayh/0n8Xl9P5UdQ
	 zux41Y1FL5HShuAez25yMh92Wg0nMpb/JF87mIzfAU/DKLVvIU97G85oGSmKI6H8HLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015205;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H3Vduk4NuTr4wVo8MRAV9fp9UiLFT3qvHsrdixmbXNE=;
	b=f9WNUM/GsITix/DEZKGNkQ4MjJoh9kFQ+iGZxakDAC3fQUMd8oSzJWkd9fdrksHRQ2cl
	 EbZG9KfFfXjskiBCtFSO7RrNZYH58Bz5jAon9oKoXEfzxLRKIL6tOAmGUf6SP5Z1zXMuX
	 IX3ZsXhF7M4PPDNJGt3/H+QdivgQzB2VGc8ObcELm2CYlfpQS1lkE1YBaRYyxLIEwOTUj
	 9iGOZ+XWTB1jtHHowiUj4Z/8npU0sRXhH7ydgpXhOl7DC2TdUZ3Q+2AzP05d5XmUY6va5
	 uxE6GxiD0gqvtbpkV2UB2s040zwehgZqV1T0vjc4v7iennmdp1Bsf44lm8kNnxuDSFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqzKxcpZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC42606A337;
	Wed, 23 Dec 2026 08:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqzKxcpZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231A71F000DA;
	Wed, 23 Dec 2026 08:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015204;
	bh=H3Vduk4NuTr4wVo8MRAV9fp9UiLFT3qvHsrdixmbXNE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RqzKxcpZdL024en012nKuhbijr0D0P9PFVkflrq3//DtmW1gn4ovaHuL95+s74oAJ
	 AUiRlNb4ecdioe1/jDefjN/12RUJay9mvTOTWzOq6tTkzuQYLLDYrI1cjIBmDfH/Nc
	 G6XYDYuolmnDXZxbO7oO4CB7bLk5QtkTkjWj6JwNIYgh+SPmvCEq5EiGfENbl1M4yY
	 h77G+TbPTExb/WnT//QxqvfedJyLThhmuGACPQocL+7h1wx8M2L97tQQXnWpv88irx
	 CeTcuItLjR36HeFgYVHNAre0qpdafJCGI+AA04TrgZiuyfCMOKqv9LB9mgD7F87s+M
	 EuJTOJ0Mo80/Q==
Date: Wed, 23 Dec 2026 09:40:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Tiffany Lin <tiffany.lin@mediatek.com>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Hans Verkuil <hverkuil@xs4all.nl>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Nathan Hebert <nhebert@chromium.org>, 
	Arnd Bergmann <arnd@arndb.de>, Irui Wang <irui.wang@mediatek.com>, 
	George Sun <george.sun@mediatek.com>, linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Neil Armstrong <neil.armstrong@linaro.org>, 
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>, Yilong Zhou <yilong.zhou@mediatek.com>
Subject: Re: [PATCH v14 01/10] dt-bindings: media: mediatek: decoder: Add
 MT8189 mediatek,vcodec-decoder
Message-ID: <20261223-cocky-indefinable-pronghorn-a2463b@quoll>
References: <20261220091337.2622229-1-kyrie.wu@mediatek.com>
 <20261220091337.2622229-2-kyrie.wu@mediatek.com>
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
In-Reply-To: <20261220091337.2622229-2-kyrie.wu@mediatek.com>

On Sun, Dec 20, 2026 at 05:13:28PM +0800, Kyrie Wu wrote:
> Add compatible for video decoder on MT8189 platform. Compared with
> former ICs, the MT8189 decoder use iommu to instead of smmu, and
> use scp architecture, the frequency is only 406MHZ, and cannot reach
> more than 700MHZ. It uses two clocks named soc-vdec and vdec. At the
> same time, the decoder supports the vp9 decoding protocol for the first
> time in single IC.
> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
> ---
>  .../bindings/media/mediatek,vcodec-subdev-decoder.yaml   | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml b/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml
> index 90722552d..2fdffce82 100644
> --- a/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml
> +++ b/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml
> @@ -76,6 +76,7 @@ properties:
>        - mediatek,mt8192-vcodec-dec
>        - mediatek,mt8186-vcodec-dec
>        - mediatek,mt8188-vcodec-dec
> +      - mediatek,mt8189-vcodec-dec
>        - mediatek,mt8195-vcodec-dec
>        - mediatek,mt8196-vcodec-dec
>  
> @@ -138,7 +139,7 @@ patternProperties:
>            Refer to bindings/iommu/mediatek,iommu.yaml.
>  
>        clocks:
> -        minItems: 4
> +        minItems: 2
>          maxItems: 5
>  
>        clock-names:
> @@ -163,6 +164,11 @@ patternProperties:
>                - const: lat
>                - const: top
>  
> +          - description: MT8189 clocks
> +            items:
> +              - const: soc-vdec
> +              - const: vdec

This should be finally fixed and properly constrained per device in
allOf:if:then.

Best regards,
Krzysztof

