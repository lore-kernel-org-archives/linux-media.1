Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797767996;
	b=DdtA+8OfAEhiFewf3r81o5u+ID/jFcVfV7b8+8NnyB7c/FphS4NmHGLx8QW55YayxZ7d
	 SH9tgw+zjxUbFC/8b/Qv9MjgOUtX1JT4mpPYp8/A36y0aH4VeEYhgf/k/w5dnCKzYm7hA
	 qKtLcm9l6gWd26ow0z/WTcYf5DU76V235hFDZaUDLlUgG5rFfdrwd1GMQrfueck6996i3
	 uOLJdzT23oAK704HCznuakcowjL74cjI3UjxE6HaOdtLp3KfPOwHYW/kFrpDfR5FNk32x
	 r2vyu4akvPy5w5Yw1ElZzc9PuI0Kxp00l53VQpKkm7yaorToLrNxxaDVR8W30MfFiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767996;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hm6i/bfJOTbSVFAipla36uHrRuXPodP2otRWhXmfXDc=;
	b=zv/twpBir3BRmuOLd7xlHzJaKHIc1YKVAte/vh4NRcm4DZfpjG8+2ehrQU92qf67EibX
	 zv+nvJ/m95qa7utrxbN8jKd6O9E+I1IfDlK+kcdhmwXtiyBYgf215BIPxWcnSXpJhpk+Z
	 is8vEkH1HrgX82htjLcxI7FxHxC8PFsSpCRiNtApbk8RIHSoElV7MphJUI/Jrukk11KOa
	 GVDOM4ZcSqgx8to2LxwAugjTjTlDATMhut83L+2hlUR8/KOfeukWyRCUtvQEyuK7x9EN7
	 BN+Gt772VWfjwvkskhEuzpzaSkx7LboddChjTt8k3gorEgvZ80krRdoMLww2Ktba6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=NjvRml1B;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UQJpRN3E;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AD4606A31A
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 11:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=NjvRml1B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UQJpRN3E
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E63361400253
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 06:59:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Sun, 20 Dec 2026 06:59:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797767993;
	 x=1797854393; bh=hm6i/bfJOTbSVFAipla36uHrRuXPodP2otRWhXmfXDc=; b=
	NjvRml1BuEgQqspAeTAPTC2w8+iwOwVLjDaTQ5h/HtTMZHlIOzX7U08JtDgQTEhi
	ITHBLGQj+lr18M6SXuwJkF3bn92hoxKfRF9ZzKMqV02AiF8jYLgGLa4lAYDRYxeM
	2YYAgsCmV7pkvSfviCmIyRbC9jOfgwZh4tq3atSYewwbarcGhrJTBL+f/FwagSij
	HkyjnWlDKTDYi8tjIl+hW++RZgMhjfBPeyyqTS94APJ6Kd0bwIxY0vHI87I6nVLE
	X1DFsztf17kLe2kDVQzNqSTEgYULXA3k0+tBZ/URMNNWcZZ+7p00AxqYcZ1s5C/c
	m6OAp3OX7v70x1c6dgKy6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797767993; x=
	1797854393; bh=hm6i/bfJOTbSVFAipla36uHrRuXPodP2otRWhXmfXDc=; b=U
	QJpRN3EBItBo+rxqnQyEDKuYVBjhujQ5FP0kuNJU0GpoGRSsCy8Yxxug4ErIPYsr
	F3DS9whdlTHPNi0TU300PlEKTAGeTb3k/Uu58vqxdHO2PV6bwFhnI9DtBxnq9VEG
	4Zo6SlUWijcTO+mWpNJdWxapwKgk+skGx4N8Lz2nlrkOaPP0mJ5NemqECFH8Ucoo
	317+zp87Y4g2RwneAOif+fhuWgM4yr481zZCfXj3WPC+BAQn+j6pVR37rYEraVKL
	r+8BJrYdjDKEJPVacdnOnU8r/ZN6bbMndhJ9Vvimv6uOMJ1e7JArozuBCPJmBW93
	7JCaNseUIyJu2g0eJFYyw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797767993; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:XlvbDTbivCW7KuWFKPAyNv7y2lSYC5+Alk+5ghbPsOGMWBf
	AjJjl2eRGtHAyJrcVPnbTcOEYEk5xCk9mtU5oIyUK4Mf9qkcHRq6UucG5MHHgh44
	Kc82P+2JZWxfpv0HjH11K2Zpv51gaNe9/i+VsSyT4cE9c0KAjpGC5zy4lVPbMJ/5
	m8Ax1sIzor3lJZ6oNt5BMv1pVmAI+0UsYyjYAo0sasBGVReKt+uZ8UB1I15K2txm
	7saqRBKk7kKnJKCvEaS7eQbRMov4TOWsmtagz+KaawUGdqF9nO92wvt+PWzx9+5N
	G2THaBxnFZz6ppbhWZYsZWHA+PJ9MdTNk+QNv1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pmPyWzfZtM/vvTNzwcaHVOY+cTv3O/Wl/j2rR0HUIOk=:y7IyqlotN/3VRKiMe3W+ps9VxgREuQu4+PINHUHjpKE=;
X-ME-Sender: <xms:OcMna-jN1B4BDC3GNBppcjx-2ZH2x14UhvQ9iJ2DSpyLPvAZj0-gIA>
    <xme:OcMnaxn8LYbQbBk_3iFAc81_X-3dwsStRZ7e-N2MXDa1AlBSDJ_pO5DVNst6QesWw
    KcRCAw8YEzfJwk-QZqNajsgR6wYHp8JiwgolPcQXHLSQ0UAajNK6uzS>
X-ME-Received: <xmr:OcMna5uhPA7VR4J8L7KZXtDFI-jLKKCSHbGAaZ1DvGSob7jxnN69aSfUN29QcQq4pA5rzNpBNJBr6wN8HKwCgbqjZefu6zw>
X-ME-Proxy-Cause: dmFkZTEIc+84QJ+7ljCJ5LzjMvo5YTyz8nsf8Ec/CggU5+z9SvN0TWFIf/pwKsvfA9t8Y0
    UQ8BK7iuk18HC7r9F/7CMa3z/tCRdGB3FTGEw3apEC4ITxVf8lMKJwfcOldiyiou0Vqdrb
    zCPPxBPYjA5hjywgvkVBCouPyeTmwzOQALABgRm4i4DjhTG4OBc1x1yBthfM+rHpOSEmX7
    8Ip7e9tFTM32mqLHkqcOmOGhm45KbcX+t562BkyeQ0o3vi6tI+c6St/FMaVHUgv3lOw5ZS
    Khqzdtey3zeNmjxAAuLR8ae4uEzhgtJvmXRdaLao17KDSrQBdz9xNwWU6j9WJYDCkUZFcH
    T1WvD9GSWyaZZCIMbt+RpsBZTssBVROKKybw4BbTB7B/24NsYB1ch1SihVMpLnb63LuYqL
    BTsS0WX3ITofL/NScvBwMqco7gR3OFk0avQ5tAOWucdIfPO/A2D69mF4g7IMRc56VgB3tw
    hkSoLlvna4BSkEQAD5Etdo/+DN2WDLALSWi0EPL1F1+0bSATC7GEylpHc8rqgA7wf7Em77
    ZbJRDPWwZ4W52TurFRyFNxAIGx7FuVX5eYpgv7SPce83MDKwWsc8RcS9YqdTdlv/S/4fJd
    G1x9SMI+Ddjy8/OgeD7jkv3+bH4FLobGj8W50PW3LA2sf6Sen26SvdwDj3hg
X-ME-Proxy: <xmx:OcMna3bGcvuZ04R-MoLWELsoSn2K2mLad_n96pVLgXDxO0Nuh4WkVA>
    <xmx:OcMnaxC0dPiP6o0eJ1R8AoJSppm-aEJfR9xAbHFTVXSeMXhULw1rlA>
    <xmx:OcMna__A2JPZuMslY4fxplCPdGNr8UhmHqUTJh7c7Vs31QBds6AUyQ>
    <xmx:OcMna9RCyoZxeSqvsfeHECjiDQ4VJR9v2k1lxOc7GhZ0xyyw6BFmtw>
    <xmx:OcMna-i-OTjQ7UkFZJHsAmXwI971ysK4i5HJZXL-VZqxoRz4yWqIP7Dt>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 06:59:53 -0500 (EST)
Date: Sun, 20 Dec 2026 12:59:50 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] media: rcar-isp: Account for the header in the
 ConfigDMA bounds check
Message-ID: <20261220115950.GN1104229@ragnatech.se>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
 <20261219184950.913310-2-hyeonjunhong330@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219184950.913310-2-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your work.

On 2026-12-20 03:49:48 +0900, Hyeonjun Hong wrote:
> risp_io_params_buffer_prepare() fills the ConfigDMA buffer with
> address/value pairs starting 8 bytes into the buffer, the first 8 bytes
> being reserved for the header. The bounds check in
> risp_conf_dma_prepare() compares the size of the pairs alone against
> RISP_IO_PARAMS_BUF_SIZE, so it accepts one pair more than fits and the
> last accepted pair is written to bytes 16384..16391 of the 16384 byte
> buffer.
> 
> The number of pairs is controlled by the parameters buffer queued by
> userspace. v4l2_isp_params_validate_buffer() accepts repeated blocks of
> the same type and a header-only block still results in register writes.
> For example 171 header-only RPPX1_PARAMS_BLOCK_TYPE_CCOR_POST blocks
> with V4L2_ISP_PARAMS_FL_BLOCK_DISABLE set (1368 bytes of block data)
> produce more than the 2047 pairs that fit.
> 
> Add defines for the header size and for the number of pairs that fit
> after it, and use the latter in the check. Also correct the comment
> that says the buffer holds 2048 pairs.
> 
> Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>

Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

> ---
>  drivers/media/platform/renesas/rcar-isp/core-io.c   |  4 ++--
>  drivers/media/platform/renesas/rcar-isp/risp-core.h | 12 ++++++++++--
>  2 files changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index b60b91f43d42..611dfbea52ad 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
>  {
>  	struct risp_conf_dma_write_desc *desc = priv;
>  
> -	/* Bounds check, 8 bytes = address (4)+ value (4). */
> -	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
> +	/* Bounds check */
> +	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
>  		return -ENOMEM;
>  
>  	(*desc->buf++) = desc->base | offset;
> diff --git a/drivers/media/platform/renesas/rcar-isp/risp-core.h b/drivers/media/platform/renesas/rcar-isp/risp-core.h
> index 627a762d6b19..5f9364297393 100644
> --- a/drivers/media/platform/renesas/rcar-isp/risp-core.h
> +++ b/drivers/media/platform/renesas/rcar-isp/risp-core.h
> @@ -23,8 +23,16 @@
>  #include <media/rppx1.h>
>  #include <media/vsp1.h>
>  
> -/* Max 2048 address + value pairs in one VSPX buffer, increase if needed. */
> -#define RISP_IO_PARAMS_BUF_SIZE	16384
> +/*
> + * One VSPX buffer holds an 8 byte header followed by address + value pairs
> + * of 8 bytes each, max 2047 pairs. Increase the buffer size if needed.
> + */
> +#define RISP_IO_PARAMS_BUF_SIZE		16384
> +#define RISP_IO_PARAMS_HEADER_SIZE	8
> +#define RISP_IO_PARAMS_PAIR_SIZE	8
> +#define RISP_IO_PARAMS_MAX_PAIRS \
> +	((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / \
> +	 RISP_IO_PARAMS_PAIR_SIZE)
>  
>  struct rcar_isp_core;
>  
> -- 
> 2.34.1
> 

-- 
Kind Regards,
Niklas Söderlund
