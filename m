Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378941;
	b=AYMEMvwx0eSikJSTxavodxhJ73cQCQaJjd1hdCXwKQNsTTyUy9G7rPZEXNIWXBAFLK+x
	 9wZTT+3+g6fCxQ2oYxjATyuKILrLZO6uNop/ti7o6LNmBlEyaVLOK20uiKnge6k9UbHOO
	 /Qz07gfwy14eC2GnJfPNz3r73s1LLOmziDuPpXnkmyuu4twKmJ8kaaVvUHWueWg6Hhkln
	 BsvHb6XsjHlkiNN0Irc9a39r+qGk0Z/7kjVQLYtWvu3TUQ2zxZR+cuasHzqf/crppbSIi
	 jCTsUHxx/slAncCLg/fA0SJIBu2H6wt5Z2jP8C7ddcvRSjF8p2JAtBbAEiygWiCD7uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378941;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xHzrncq9Oej8qYe+S0YQYhRoSFdxeuyHL57Y0YBP81s=;
	b=RZsXjPIqNhQi4YpOYxtk2mv0IEo7axRmHLGx6hdj9kYXLkCHiZ74wlSxJhRGi547E+Ll
	 m2nyK56LmigDXyELI+mPfgQbnwKcjg/kkj9XmJGoXGdU+drMtKFu78MIb6XoTpOQHJ9Ht
	 GbVx7peB3IqW3rCU2NhmxqkZxx1qZncAaAfHfWBGbOTyNciQogDKN9flijdgV9BdQqiAK
	 BqECuRn71eKASrm/lHi3cDwzg2RwgCgDI7/CzKJNcNZQdHSQWQNnh++rcbgwNPqiyxYoT
	 iyXqr1Y0EEmYKI5S6TElUbHsP33AMhyBerglFXaTPhu9hyjVSjx8LAkFjIHl92ExE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm5eG+gf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2DD606A31A;
	Sun, 27 Dec 2026 13:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm5eG+gf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E808B1F000D9;
	Sun, 27 Dec 2026 13:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798378941;
	bh=xHzrncq9Oej8qYe+S0YQYhRoSFdxeuyHL57Y0YBP81s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Pm5eG+gfbsVADhQlTO1KodhOGzI9o9qCLQcdA3O4rkwBvoQIm3Nxcp6azBxAoTx81
	 6/1X9sXMt2Ieow4/LOo6qmrLNANLQCONNdTkTS2qfxmUuod/HyDkMq1EBJeZd+L7eW
	 FXGxUFcYcKHPy2vKvU7ksalVEEOgCc4sjM4CAt8Ge75yhpx5bG+r2kJUmd5Sk6kCvR
	 P7/ItLqJcvih9gqVm2as9yGTH0D5rmVR+U8yWchsI0lgCLCRCjF4+9CUwqaPDG965q
	 O7MUkKIDMBVeyfBLfezFPT/6IxSSGPUHZZtquyO7T2JUmNOQ6rFB7NF6YHAZJEv64j
	 IG7xscNp2xG6w==
Message-ID: <3e31a3c4-7a2c-4c7e-bd6e-8f8dee8bf2a3@kernel.org>
Date: Sun, 27 Dec 2026 15:42:17 +0200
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
Subject: Re: [PATCH v2 03/14] media: microchip-isc: fix DPC black level scale
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 mchehab@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-2-balakrishnan.s@microchip.com>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261223130555.697160-2-balakrishnan.s@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 15:05, Balakrishnan Sambath wrote:
> isc_sama7g5_config_dpc() writes a fixed BLOFF of 64, the 10-bit black
> level. Derive it from pfe_cfg0_bps: 16 at 8 bits, 64 at 10 bits, 256 at
> 12 bits.
> 
> ISC_DPC_CFG_BLOFF_MASK is GENMASK(31, 24), but BLOFST is 9 bits at bits
> 31 to 23. A 10-bit stream programmed 128 instead of 64.
> 
> Add DPC_BLCENABLE to ISC_SAMA7G5_PIPELINE. The mask dropped it, so Y10
> never got black level correction.
> 
> Fixes: a911e9274434 ("media: atmel: atmel-isc: add register description for additional modules")
> Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
> ---
>  .../media/platform/microchip/microchip-isc-regs.h  |  4 ++--
>  .../platform/microchip/microchip-sama7g5-isc.c     | 14 +++++++++++---
>  2 files changed, 13 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/microchip/microchip-isc-regs.h b/drivers/media/platform/microchip/microchip-isc-regs.h
> index fe145b142b82..91ad94dcc162 100644
> --- a/drivers/media/platform/microchip/microchip-isc-regs.h
> +++ b/drivers/media/platform/microchip/microchip-isc-regs.h
> @@ -114,8 +114,8 @@
>  #define ISC_DPC_CFG_GDCCLP_SHIFT	20
>  #define ISC_DPC_CFG_GDCCLP_MASK		GENMASK(22, 20)
>  
> -#define ISC_DPC_CFG_BLOFF_SHIFT		24
> -#define ISC_DPC_CFG_BLOFF_MASK		GENMASK(31, 24)
> +#define ISC_DPC_CFG_BLOFF_SHIFT		23
> +#define ISC_DPC_CFG_BLOFF_MASK		GENMASK(31, 23)
>  
>  #define ISC_DPC_CFG_BAYCFG_SHIFT	0
>  #define ISC_DPC_CFG_BAYCFG_MASK		GENMASK(1, 0)
> diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> index 2f4f69b78b5e..57cc00c5593f 100644
> --- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> +++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> @@ -70,8 +70,8 @@ static const struct isc_xisc_data isc_sam9x7_data = {
>  };
>  
>  #define ISC_SAMA7G5_PIPELINE \
> -	(WB_ENABLE | CFA_ENABLE | CC_ENABLE | GAM_ENABLES | CSC_ENABLE | \
> -	CBC_ENABLE | SUB422_ENABLE | SUB420_ENABLE)
> +	(DPC_BLCENABLE | WB_ENABLE | CFA_ENABLE | CC_ENABLE | GAM_ENABLES | \
> +	CSC_ENABLE | CBC_ENABLE | SUB422_ENABLE | SUB420_ENABLE)
>  
>  /* This is a list of the formats that the ISC can *output* */
>  static const struct isc_format sama7g5_controller_formats[] = {
> @@ -300,9 +300,17 @@ static void isc_sama7g5_config_dpc(struct isc_device *isc)
>  {
>  	u32 bay_cfg = isc->config.sd_format->cfa_baycfg;
>  	struct regmap *regmap = isc->regmap;
> +	u32 bloff;
> +
> +	/*
> +	 * The black level is 1/16 of full scale, 64 at 10 bits. The BPS

what is '1/16 of full scale' ?

> +	 * code counts down from 4 at 8 bits to 0 at 12 bits, so the level
Maybe you ment the BPS 'value' ?

> +	 * is 256 >> code, 16 at 8 bits up to 256 at 12 bits.
> +	 */
> +	bloff = 256u >> isc->config.sd_format->pfe_cfg0_bps;
>  
>  	regmap_update_bits(regmap, ISC_DPC_CFG, ISC_DPC_CFG_BLOFF_MASK,
> -			   (64 << ISC_DPC_CFG_BLOFF_SHIFT));
> +			   (bloff << ISC_DPC_CFG_BLOFF_SHIFT));
>  	regmap_update_bits(regmap, ISC_DPC_CFG, ISC_DPC_CFG_BAYCFG_MASK,
>  			   (bay_cfg << ISC_DPC_CFG_BAYCFG_SHIFT));
>  }

