Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229064;
	b=Z1ENAfwpfG/TPCZwbu2HxHaaQsDcDAHENvqoBR5EP/HWr8vuGnHfptzP6u4HD3b6DBxX
	 +1LfYD6uavsIhRM+v1fcMPkunzf8hMKleqjVZmoePjvCEC+5foZvzjI0IEAdSI0KGwgJx
	 5LaAZUogwKhHSZynudCf6k/d3M7S2GGXy3MRLgTCpHbRG30qTN2Mbws1NFWTPnX4EU4XC
	 C2c4fqYtfa8Ad9Hb57NWsTe2Zk7fhnSxi2bc4mS1wRT9LkJ8vE9I4G0UdFKTfgwa/0CjV
	 sSdvz5QF2o8qzE9xwr0QjAU42+yOAiycPFslplmcDOXdNLniD3AD27H9mZFANrfu/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229064;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=mj5PcI2WnTKT0/RvDmAwE3y4jWbZ5HCGfxXF25+HOTM=;
	b=0s6/p1fhM5TK101ZfNAkGqEvZ/SYh9Dg/PgcmAgma2RYw6GCoa2yr3U0SItC+pfM7iOc
	 9JPaAh2ghtVYuyEVyUthmAYl8cG/TOozUZp8MGGtq6o4tLcBO5oVGNxObIgyRl4YwsjNk
	 bXaK0ts9dPS1dsynE90OLWo5s+8sZx5YpnR9B+WWSm4ijyyRKVFihhkrGviJmG1acA0u8
	 2aXAUJ0+wDWKLX9ojAbYxMPq3pWbEgt121ElYFMCxSxJwVyPRMNzP/+1o50YshiiDpKFr
	 /cAZXyv0S4r4sFVmQ1AA+io6gxxb5fhVPcMQb7YBpG6ofd7B6yC5nGxFPUTg83UeDUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=uPY7EZA2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iPxIU2IF;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F6F606A32D
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 16:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F6F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=uPY7EZA2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iPxIU2IF
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9F481140010E
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:31:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 02 Dec 2026 11:31:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796229062;
	 x=1796315462; bh=mj5PcI2WnTKT0/RvDmAwE3y4jWbZ5HCGfxXF25+HOTM=; b=
	uPY7EZA2F/VJpxQIWqEf0G9lMJkFhx/f8/KGXAqFC1NEc8ra/nBLeG1dL18X7bGX
	U5B4aMXKRP6I+iBPFFJ05QnabdMBKg0xsMq7cNbNeVhY7g/H1iDJMZvbu0jtC/QX
	y8BEizAlwfv/luJBXOIk2vdu+UDYEX+WhwKx5pDOfCB88gGkiajosKhl5kcmEhEb
	JRzoW779C1ptuRXcz+PldqGilmbdDPzZQ872PYxLbL6Y5AtL7gxt39UUicJgOreS
	96aXmqHhLRYAsQDIGesiIxYsvTytkrzuB9asSL9R3XnnplzsODjuxAalNKIHZkt3
	QwrO5lZCsLpQ4Ea5SgFU9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796229062; x=
	1796315462; bh=mj5PcI2WnTKT0/RvDmAwE3y4jWbZ5HCGfxXF25+HOTM=; b=i
	PxIU2IFYBiNMrRbUrMLYZaxJhV/kp/BGQxdrv+O0xycxNrUFJXM/JflbjhhSFo5I
	GBe9c2q8tF8AeFFkubU1gyK8SuU1iUg/LgLVCd0RsygVFCGGPXsTJG2Ax9/UOPuW
	PsppNF8Snwh+v64qYigiKy5ME0wmQn7cOvKrjD41yqXhFve9IHcNDLqMe+d/pw/R
	jDsQYWZWm/VgaWjUqlQtPyGd9P9RqIkdP8y2Tr4UPGZMfX/YfxJd+c6IlzBomGBH
	/XwwvbVveJoOmvmumTr5+nUrwN41sdOpT/G8NeZ3sArJA2UGQJ7uXK6KUOhPxKoz
	t6C00R/uMcR4tBS6JzBtQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796229062; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:ycQMj1FdlwLCE6I7/QdPp3kJIlH33jsjZzGZZhye5LR9It2
	PeJKeDVQQit/rxHXaON6rPlh/9HkQ26jy0ebGGASeaUBXV8bxw7sFntZ8uQtbxHR
	f6U+pHKzZ3FYGYgueA8yYdlMh+0svyMlKgXUe5e/coFbovWvQBeI6AeHOCFnwPf9
	nntrs2kR/CWDqb6MU9AsfAVoEXW4fkNjUwpm2Qs8m7RgabqeB9IRpbI1Jf7S3gFF
	trFZoBIe3JBeeB3UH7sSOGXaYD4S2Wf8qkNAfZpOtlHDsXdeOH/KQ7AYwQx4NMwh
	XXyGPLJs5axKYKy6GJCJ6e3tXRCaByaAu7Cj1jQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OH/l8e9oGeT+dgjdH3XCvs2o/cfLnqZETwGtO72DV48=:ExMo1GmGhxLOlzGEYU744yjRZIXCEqxUKSCdFP1c5hg=;
X-ME-Sender: <xms:xkcQa2WSYl37iBHlvPsnjgSeqstvKtC5cFWuK__QGRm54jWTY4g33A>
    <xme:xkcQa_fnuGRPUlX_PVSB61eplcdeNe0H8C6GruVFVG7b8_xSl8dP3kHZTpEZFdtmM
    2sVLiy_Li8wHOkWFaYvbX6fq4ppAmX6KdXxEoBUKC8IHF-tDfUERr5a>
X-ME-Received: <xmr:xkcQa6JjYxphQKuMRO_YGC-9-gT6UlE4Xs-T1-yPPnQrQ1PtlCfFRHSBRVfEgsGC9OdCwtUnD0g_3yb0SMsbQkYO4tmvF7g>
X-ME-Proxy-Cause: dmFkZTGw/XewOeUkQeAJnXerRBTRFvNKu3gs08OF8omX2P4OzN/0wL0widKVoh8YTN86RQ
    VAv0C1XwkYpA4dqsG0yhIKSeE/132Xi7kK2fyZMgrm6yL698cUjw/EDYTdL/ZVICyNo91x
    VPI19loR34nvRosYFj5upJEslm6F+hGvMsdXBvzUxmtHDJroNzKNec0uJF1go3I8V7xeyq
    aFykd4iQRe4v2LQRDxp5uL52VLr7JGWOuy9p9CX1YbL4a2kqnkcx3rrTsiJXaXTJnhuAZx
    ynn8rBQhzprUwkDbpHb3VJBxopBHvj6Ys1vcrx70O/W7u85mOaFs4BVi7XCrlfGq5ssTcJ
    fM/0FJZuIq3fraJYg8MZjaNHhNSPpxfz1CFzbRTPiRZLd73ljTlRuspPgvvGMe1Akm1/Lm
    LSkZC8O/g88fjV/gZZ6ZkAwhruP7eQAM4DXzdOsbjBSOPqZdjjAjs6hwq1H30kioXdXklA
    DM3GjogKTkhoWqjhUgQ/ak5DAInY70iuLfgM06zRKKaincF7oyKV2RhR6s/HOr9G3VPn63
    ggAzUOjya5d46HWf63HKvnapPX5M8zIZvBlxxOZUVbdqH3GC5OYa00CsS08mxmimsp3z68
    CXQ5EaO40iTGRtPChxD+vANcZKWJmhNWBr/dn6fJmo8mZGsVrBk/GVyiOglA
X-ME-Proxy: <xmx:xkcQa8wnrV6HfbyFtEDO0kfvgWGFUOa34NApp8gUnx_8mavGUwb08g>
    <xmx:xkcQawvwLIsPmYpQerMex7stdPNYE_uca0omStws5jVMv1AXCvFYfw>
    <xmx:xkcQa_AS9z6oBcnEcDsZRsSniMhEUsPc2A0w1dt0h8QSwuYAFoSfaQ>
    <xmx:xkcQayGXQtdIZl7DI4UlC_q9r3H9e8TRdDAbXV6mBWjzxFo1tQL2qQ>
    <xmx:xkcQa9dp8kgwNadnEWnafUwoiqTWQkWA92b-G-iRKeYbKQJoNgQemzu->
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:31:01 -0500 (EST)
Date: Wed, 2 Dec 2026 17:31:00 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the
 ConfigDMA buffer is full
Message-ID: <20261202163100.GH3157946@ragnatech.se>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
 <20261202151718.694973-3-hyeonjunhong330@gmail.com>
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
In-Reply-To: <20261202151718.694973-3-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your work.

On 2026-12-03 00:17:18 +0900, Hyeonjun Hong wrote:
> risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
> full, but the rppx1 block handlers that call it do not check the result
> of the write callback. rppx1_params() then returns 0, the remaining
> register writes are dropped without notice and the truncated
> configuration is queued.
> 
> Record the condition in the write descriptor and fail
> risp_io_params_buffer_prepare() if it was hit, instead of adding error
> handling to every write in the rppx1 block handlers.
> 
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
>  drivers/media/platform/renesas/rcar-isp/core-io.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index 5c6018491160..a5f18aeb1f28 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -501,6 +501,7 @@ struct risp_conf_dma_write_desc {
>  	u32 *buf;
>  	u32 base;
>  	unsigned int count;
> +	bool overflow;

I don't like adding a flag for this, and it's not needed...

>  };
>  
>  static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
> @@ -508,8 +509,10 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
>  	struct risp_conf_dma_write_desc *desc = priv;
>  
>  	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
> -	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
> +	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE) {

... This check while also setting the new overflow flag will return 
-ENOMEM ...


> +		desc->overflow = true;
>  		return -ENOMEM;
> +	}
>  
>  	(*desc->buf++) = desc->base | offset;
>  	(*desc->buf++) = value;
> @@ -534,6 +537,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
>  	desc.buf = cpu_addr + 2;
>  	desc.base = io->core->rppaddr;
>  	desc.count = 0;
> +	desc.overflow = false;
>  
>  	/* Fill params body. */
>  	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
> @@ -541,6 +545,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
>  	if (ret)
>  		return ret;

... Which will be propagated and returned here ...


>  
> +	/* The block handlers do not check the result of the write callback. */
> +	if (desc.overflow)
> +		return -ENOMEM;


... So this check will never be reached.

> +
>  	/* Fill params header. */
>  	cpu_addr[0] = desc.count;
>  	cpu_addr[1] = 0x0;
> -- 
> 2.34.1
> 

-- 
Kind Regards,
Niklas Söderlund
