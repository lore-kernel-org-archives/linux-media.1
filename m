Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128965;
	b=tN32mUH+jiZmOgOQD9uUGDMBp2B0ig+ISaimyvr0X/zqPt11HfebiRUma0Nl+31XemEq
	 aDv6vx+C/nsS99lIILUPY9j5ixniCgvaP1PFjUILsD0HKCvEA0sK4Ftl49yUxAgxXzjbS
	 vO2VVBree7LbkF7RgjAyc2yFlxPiFcYlnmdgLoGJY6cHzWVFeAoWNMi8zJRkaWTNDe1lK
	 uVnX0h62PDLGMrZhw7OuV/s0nf4zUpJUipn/P93nAYPrBKyfVhscpJkLk1pTAE5LaWgOJ
	 5hwipExcE5h1prDCCKcrf+yF85rt2MGn4GpeBoA9eCOmjQ62JN9NXATDejEhcrKsxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128965;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EEIkMj6J/Vcb6Z+Tn32Aw47uegQUVnbzG0qEiUUyEKs=;
	b=Nw7RNvrmtereCsz4LWKwpg0CdiYPidmku5aK/Kj1xXCJSCl76N/BgyfXq2w/rRr1BowU
	 0mnZfvuDBv6BgHAGwmclylReRxo6m8jdkYj12gPj9n8XqCGyo2ZUxdOP0gdT4hZPaxdij
	 jEmYJyIXu1yYVcgVfwgwBlMvpl0YOlK9aO0mwldy74cXyA4KDY/aga7zzNVStw9M/8R9E
	 aalvN28soYv6SDl1ypYwduDtmRo9JFEe5rA73V6RNQdlQERjL2wc1e47LXLZlGfy/tASF
	 8FHUPGb4FZNQL9Hb9AxV0d0CfYB7nkp2VBPYz2A9RXvZ1lBjrJIapjQkdJSOr/Gm5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcgSw7+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EE2606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 12:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcgSw7+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CCB1F00893;
	Tue,  1 Dec 2026 12:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128965;
	bh=EEIkMj6J/Vcb6Z+Tn32Aw47uegQUVnbzG0qEiUUyEKs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bcgSw7+BH5/Xjl7p/hx86HjaQ96AIaANb5WcKUypb6S9tM8USwXmDPUWv19rkofJH
	 ZwNnZQnEtTsuwLtNbsKc9h3g95k6U0CC22LmORHYxhcPmhd8iYjTLiy1ArUTnghG+h
	 fqrwWnpFwP0UTohSNKU7DH/F6ZgMmGNSaT26R0ZVQvR7ef0MDRU6ELwBXcBJbErHdG
	 IpuQbI83ZJnsvBTuBOfYWD/mi1j2+9991P6rY8FxDFsob7PY4jWC7dzj3ZM71Aod3I
	 /o/PeaL/3s9h/+zZEq4ln938zdAIdWD2+KtAbVi9P0hU0OTgpipkGNYHSLuvdrC9L9
	 K0soWNWByzQRw==
Message-ID: <e0f6627b-41ef-411b-b473-2b9eb21c0b9b@kernel.org>
Date: Tue, 1 Dec 2026 13:42:42 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: stm32: dcmipp: pixelproc: Fix width limit for
 downsize block
To: Lin Huiyi <xinghui79@qq.com>, hugues.fruchet@foss.st.com,
 alain.volmat@foss.st.com
Cc: mchehab@kernel.org, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux-media@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <tencent_DD0D5C43E6880672BA8E753F24E7EB37CD06@qq.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <tencent_DD0D5C43E6880672BA8E753F24E7EB37CD06@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Alain,

Can you review this? It sounds plausible, but someone with the datasheet should
verify this.

Regards,

	Hans

On 29/11/2026 18:42, Lin Huiyi wrote:
> The pixelproc subdev advertises a maximum width of
> DCMIPP_FRAME_MAX_WIDTH (4096), but the downsize block target size
> register DCMIPP_PxDSSZR stores the width in a 12-bit field
> (GENMASK(11,0)) which can hold at most 4095. Composing a full
> 4096-pixel wide stream therefore writes 4096 into the register,
> setting bit 12 outside of the HSIZE field and leaving the field
> itself at 0.
> 
> Clamp the pixelproc width to the largest value the field can
> represent (4095).
> 
> Fixes: 239cf9e5fda1 ("media: stm32: dcmipp: pixelproc: addition of dcmipp-pixelproc subdev")
> Signed-off-by: Lin Huiyi <xinghui79@qq.com>
> ---
>  .../platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c     | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
> index 7d8e5f0863..779c898793 100644
> --- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
> +++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
> @@ -455,8 +455,14 @@ dcmipp_pixelproc_adjust_fmt(struct dcmipp_pixelproc_device *pixelproc,
>  	if (!vpix)
>  		fmt->code = PIXELPROC_MEDIA_BUS_FMT_DEFAULT;
>  
> +	/*
> +	 * The downsize target size register DCMIPP_PxDSSZR stores the
> +	 * output width in a 12-bit field which can not hold
> +	 * DCMIPP_FRAME_MAX_WIDTH, clamp the width to the largest value
> +	 * the field can represent.
> +	 */
>  	fmt->width = clamp_t(u32, fmt->width, DCMIPP_FRAME_MIN_WIDTH,
> -			     DCMIPP_FRAME_MAX_WIDTH);
> +			     DCMIPP_PxDSSZR_HSIZE_MASK);
>  	fmt->height = clamp_t(u32, fmt->height, DCMIPP_FRAME_MIN_HEIGHT,
>  			      DCMIPP_FRAME_MAX_HEIGHT);
>  

