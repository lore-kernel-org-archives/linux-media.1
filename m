Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111640;
	b=pqi5WGgGatDBLrsTGJgRxIOcig0NHLz8ezb2J+s4g0JS4akjNEz4pubuA+WuOHbhjdH3
	 BTntoAEgE1wSKIuGEncZPv/w4/idtoe02+lJkZNcb0Jol+pA0umtdWhVSuLtRcqReI67f
	 Sgc4Es/Wr5rvqqnAPMhkeMaOJqt6cOdXNuVeGAMy2R+2oJnq2sABzy9O3kslbfujWAt2Q
	 6alhZOtrUW2OlrKz75P8qZR/j3qCZsiGPuq21LBHVlxlMIwRlH16pRNoAL5C84O2s31GR
	 dbZH/iY+pi63pUPF5mIb9kWlsB2IAa9xvgVU/iZ5NGUtwZGbs/4IiJaEFTH66DD8bGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111640;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=toKv+jsNmEZz4rLa6HJySPXittcMtp6/+qoWSv+d5Ts=;
	b=l8NL/fTR3/sP2wuhXaQTQKSjtQYlja37GwseFaYTJIr3MEtFnPRxs/nS09c2Z1wxrt2m
	 MXMb3oCQ8RVC1Iqm7eyXZH4cLqAprB/Te0WVIxBFy7F7lmM+aDyv1Re7Jlyf5hC7XNAdD
	 GCd9vA/JIaOkFZxvis0ZpVDumVLpKbH4JRFKdJxoVzXx2b18LRkVP8wf0vqCasepeY5j0
	 lgcin28OHTYDP47R7bqSLjj7wJu/9d74gVV98DT4nBwJGjAPDkS4syaYb513WwFWCvIuI
	 IciSFminc35DVN+7lTn64M5MT4LtfU/xqUqVkZkV0U7oxJwp2W1DVabfpDxdr2YHlew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOlMJOLl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4985606A31A;
	Thu, 24 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOlMJOLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AABC1F000D9;
	Thu, 24 Dec 2026 11:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111640;
	bh=toKv+jsNmEZz4rLa6HJySPXittcMtp6/+qoWSv+d5Ts=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nOlMJOLlVOdXLtBn7egysXqMMubCmk8J50w+QlCLGYa0Bq1s7QdnuGG4fcBGPwUvO
	 tw4alk7mU057s5IePpzftxQxlye+8UFBhsPFjZDWPOsc2CZ+epaPFZWcA3MFtfCKxf
	 e/VSBiw6vF6d9zhEO4nvr3t2LcE5YfjZZeTXVEEUawdMDIf/nuN+ciSRUbXSTER/md
	 VzfcOdYE8w/TIM2+cu2m1bEjaJoZg7so56e6E0x2g2NXDWN2AwO5mt42gZZYu0lIcv
	 VJBlnNiY98BPh6K57Nd/JRkIhdKk+mPyra9/tQuFpLT5KEXhn+qNbe7o5VDri/humB
	 yzQvR9BnwnYQA==
Message-ID: <1c9ac1d9-b0c4-4832-ab7d-6c6579d8766f@kernel.org>
Date: Thu, 24 Dec 2026 13:27:16 +0200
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
Subject: Re: [PATCH v2 04/14] media: microchip-isc: keep WB on SAMA7G5 Bayer
 output
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 mchehab@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-3-balakrishnan.s@microchip.com>
From: Eugen Hristev <ehristev@kernel.org>
Content-Language: en-US
In-Reply-To: <20261223130555.697160-3-balakrishnan.s@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 15:05, Balakrishnan Sambath wrote:
> Set bits_pipeline to WB_ENABLE only for raw formats in
> isc_sama7g5_adapt_pipeline(). With DPC_BLCENABLE now in
> ISC_SAMA7G5_PIPELINE, raw formats would otherwise get DPC black level
> correction too. Y10 is not in the raw format list, so this path does not
> change it.
> 
> Arm the histogram and activate do_wb_ctrl only when WB_ENABLE is set in
> bits_pipeline, including the AWB auto restart path.
> 
> Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
> Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
> ---
>  drivers/media/platform/microchip/microchip-isc-base.c |  7 +++++--
>  .../media/platform/microchip/microchip-sama7g5-isc.c  | 11 +++++++++++
>  2 files changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/drivers/media/platform/microchip/microchip-isc-base.c
> index 963d5fd53b58..4cbdc43da715 100644
> --- a/drivers/media/platform/microchip/microchip-isc-base.c
> +++ b/drivers/media/platform/microchip/microchip-isc-base.c
> @@ -316,8 +316,9 @@ static int isc_configure(struct isc_device *isc)
>  	/*
>  	 * The current implemented histogram is available for RAW R, B, GB, GR
>  	 * channels. We need to check if sensor is outputting RAW BAYER
> +	 * and that the pipeline still has the WB stage.
>  	 */
> -	if (isc->ctrls.awb &&
> +	if (isc->ctrls.awb && (pipeline & WB_ENABLE) &&
>  	    ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code))
>  		isc_set_histogram(isc, true);
>  	else
> @@ -387,7 +388,8 @@ static int isc_start_streaming(struct vb2_queue *vq, unsigned int count)
>  	spin_unlock_irqrestore(&isc->dma_queue_lock, flags);
>  
>  	/* if we streaming from RAW, we can do one-shot white balance adj */
> -	if (ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code))
> +	if (ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code) &&
> +	    (isc->config.bits_pipeline & WB_ENABLE))
>  		v4l2_ctrl_activate(isc->do_wb_ctrl, true);
>  
>  	return 0;
> @@ -1539,6 +1541,7 @@ static int isc_s_awb_ctrl(struct v4l2_ctrl *ctrl)
>  
>  		/* if we have autowhitebalance on, start histogram procedure */
>  		if (ctrls->awb == ISC_WB_AUTO &&
> +		    (isc->config.bits_pipeline & WB_ENABLE) &&
>  		    vb2_is_streaming(&isc->vb2_vidq) &&
>  		    ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code))
>  			isc_set_histogram(isc, true);
> diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> index 57cc00c5593f..ade810377413 100644
> --- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> +++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
> @@ -335,6 +335,17 @@ static void isc_sama7g5_config_rlp(struct isc_device *isc)
>  
>  static void isc_sama7g5_adapt_pipeline(struct isc_device *isc)
>  {
> +	const struct isc_format *fmt;
> +	u32 i;
> +
> +	for (i = 0; i < isc->controller_formats_size; i++) {
> +		fmt = &isc->controller_formats[i];
> +		if (fmt->fourcc == isc->try_config.fourcc && fmt->raw) {
> +			isc->try_config.bits_pipeline = WB_ENABLE;

did you intend to rewrite the bits to all zeros and then set WB ? or
maybe you wanted just to enable WB ?

> +			return;
> +		}
> +	}
> +
>  	isc->try_config.bits_pipeline &= ISC_SAMA7G5_PIPELINE;
>  }
>  

