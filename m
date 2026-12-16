Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415318;
	b=iKgZi+cUpUcSns7LABrXMPUZOrsFtSr9lJeiHdnvgu9A61bBKvsYQ3tAeMQGlx4TXRXo
	 1GeQaon7JqPnVV2scUGrHD2lOLh+wSlVc1LTNzXytTXLIDDDkTdaYXeen0ihsvLzvZR9Y
	 KDt91+CCS2qiAyHNskd+oTaWvv0KYpCahZMaf8ABweyXzSjJZcVQYa4TYy4GhQC2ArVRk
	 nlM4JM72guGNlmSd8y9id4ZE7T9+WZQwqHYpkfhXzCd6cqVkexsvBB8dTGdJ1VFDrtaBG
	 Dw4SZya7EXa0ygjhoFNMJWvs//AIbQu4E98F4FtuwWk+LQgQZnD8jl/GFzJT0B7mMcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415318;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ylabkLWO7kkapLDGaWpMSNoaN8aedywT6W7q8V0SiUI=;
	b=ayMURGa3QU379666qIhlqY/B2NLck4eyyTodT0bSG2yPkRjtZCSPVg5eX2RxSuJBKTA4
	 GrPjHzlUaZakqSh/eDM7+zY4FmWDFC9ZXQjlWs0IwL4PNHF0jy2hEgXhnH61fSBuiq1cI
	 GzLS/bJ7/wsUi+YRHNq7/wWSBd62RPPxg8npYhAvrAWoeByBtp6YGn30OL94ghgBgglnO
	 v7dlGCmuXvDzTEQqAhroJkSiTbdvmreGmEgUv8Ew6lmM785N/0IozAA+jZMSbjEVPT66t
	 gdM/zvUBWBvha240OOYkSPjVz0EHIHSpjoEM9/DlQ/ea+yirNSC3I8jEd7/Sbm5yVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b="poLO1d/U";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Irste54f;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD03606A31F
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=poLO1d/U;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Irste54f
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 83B0C1D00169
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 05:01:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 05:01:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797415314;
	 x=1797501714; bh=ylabkLWO7kkapLDGaWpMSNoaN8aedywT6W7q8V0SiUI=; b=
	poLO1d/U9eZgKXCqDFmT2PXS3PS5X/pEvr6nbSkw3ZFRZScuqp67pu/tVL7RzeBv
	QNIPMcQoucWVubB1Ysw+gJnoNuOh7SSZ4cMCDdqxcQ3Y4UoTS5sXP7ovw90Fnegl
	7Vp7zXqW2WYjpjegAQtniszFSaMCCr4LtgLtMaes//MKXby/Re12U0jZdNqaGGOH
	gOF5d66PWKn7Pn7783KzgrTrwSHJxwNkK9lHwmyuqWd9IcPVB/2lz+buhmJ6Aeuu
	7MZejyE1fM1X/xUjD43qcSgjETxPBxzRPxgkQtRp/2Ge20um4TfJWlOW44kRO5Ld
	s0pUcvrLU1Z5Uy9CDt5ZkA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797415314; x=
	1797501714; bh=ylabkLWO7kkapLDGaWpMSNoaN8aedywT6W7q8V0SiUI=; b=I
	rste54fSSNcNX4BAzc5jJlB50YDeqkfLNWLvoswjXAHj3wJ/jb0PmacBA3FkxHBm
	sXdLHqHZMVOXrpvOsw43ITd6xI/iZmjiqDpKK94wzdJZGsWr3Ukbun5ZzZ4e5r1a
	JVq7RWFaC8GBVDWZrYE0RyT/SQ5iWte6HiZlxwkHhhWV7HF0fAym2tinwJ/tClu2
	YDMufyuiAxlMH9kH/Iiroda81eDwcLMs3JetLg9o96qmkpoE7MStpKXCW/D7QUVn
	TlSzvGDw7Pe53/YgIK4+C2xAYph51hLOx5ZEePgAnGkGaiZyaXqjuLNBrjcBFQ/6
	7wt2ealA9TfWKAAFoEjaw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797415314; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRlY2guc2U+;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Jbk8/BFJVysQ4kKFaP3bamB7VwZruY2akFtY7UZirZkEhfK
	+S2q7jVCXe8uGSbYHjcGkFZLPA/AFMHbbJ27/3ZKaO/furHS07Dso8WQHOAqDPsB
	+o2eWnL+I94dFhlxavhjOXZ9+TQncdEViZCkVKlZQNZo/u4YC/pmeC3Agzbtfh7P
	U0dmO4kkLyEOey8kBGar5E59sh/I1VTt9AbiBTZlC0IDh6Qd0Yh65ZdLPpGRw2oW
	BIgpOrCkGc2MZhvKBSrBGKZaqukmFfZCJjkIrcea5T1pCHsVoA9TCrGs1J9RErJ0
	AVjutR3npg2CWZ/Aom6nDHVwW2asTVtXeHbyt5w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3uv6VaozY0TTy3vnn4tPTuOsQ833VuPmQkQZ7dwPir0=:8F76qdOiGyeA632Flc+efYFmI8ENbRs1CpnoTEGuNK0=;
X-ME-Sender: <xms:kmEia8l8fhewPVy5bTI3uWBSpLYfnZtq6sZBpnkSrkzIgcor9L55Ew>
    <xme:kmEia4gD7gnhdA9skMhVrrcjIlvbY1OVoKBoycvQFbwB-dmABLW_QxzVido5Kistw
    L8361umgUGa2KsSdF4jE-kgchZ84gNPSryXzBcy-aTvkZq-wiHPBoQ>
X-ME-Received: <xmr:kmEia-iT0bwVtKYU_IL296gnfyC_76IgXJzxEE__ul4wk4ZeoTYa_ck2GalNidJpTsFPdXDEWJp5TxN_IZsqw3pdPraP0gU>
X-ME-Proxy-Cause: dmFkZTEsUJIJrEORVLgWR7SbSQOZ71IzA3QMfrr9eb9WUH7HYFhg5xBZupIGivZGrFS5k2
    k4qxY4QwBpOFOJ+kMNm+ueBUlkK/63KB9hCAcY2NjgU9vjzavbcEpwIzvFV/QkP1a4wX3k
    zHSESO9Uxf7Ga5xLdaIMHdB9J/ko72MUAVaocYr6GLC2CStqwnhKBvgefnlUoy5fZOBEUG
    k7cIdp1swWr41eKLqAU0ydqyG+le04fkE/SZjiwvL09BWGgCDEZ+3FMRIKAZz2GJl5o1Td
    dybsV5G2c9lVunIjiRwkaIJ21RHyG2TbqgPPHwAMW/BlvUGNF1H5GoR3US6lQYtWD1rzhj
    8nC6Ixt7JS0dOemfO2z0wUt+j/raPaLnUPYfRUi7QNn3+WMOMIIdlXncS5oKW50KDk6FRS
    B0FSwzsNPQLRghU+L8K9nUv9bV2AHGNv8RiDERAxZpGssSLbNrbEE9NiNWJ3m2hPZD2TUM
    RlFUbGK9/8tEEhVmk8Ow+/8dNSyfl1abA243KNl4+jAEhKhyubTcnq0GrsKTeaols/C4ql
    Kr/0WLB/vV9dwBXgEGl1bOUAhMCpvtpI4+a0G3TTAYo/cyzvoFLePcqIyJbLWC4INMEc6e
    dvEfyJd3s6kdHrTF5VbWE2xMvIR+DqaPogZfL4xLvwEXL/qhvXjRk88CVwaw
X-ME-Proxy: <xmx:kmEiaytdxNcWGoox7oJCwR7jqzPKZZZz8xyrWyKnFae_v3bdcPhHaQ>
    <xmx:kmEia-uaaz_kIuzDQg6qC-WvII_6ZCg4cpHH0Qb5FcBhYhLsleEP1Q>
    <xmx:kmEia4pfJHntheCt9V9zUSZcn6Y4gXMoCcb6zoky9pZ569QjutoKWQ>
    <xmx:kmEia9Ix9SBRhinR3kJpU7V7St5MvN70-ymj7oHdXk2DQYmj4amTnw>
    <xmx:kmEia2N90BAoB_AsRTlIQXrFjKeq8YDH1L8YcAYFFNYHdeHQEcmkmArc>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 05:01:53 -0500 (EST)
Date: Wed, 16 Dec 2026 11:01:47 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	=?utf-8?Q?Barnab=C3=A1s_P=C5=91cze?= <barnabas.pocze+renesas@ideasonboard.com>,
	Yusuke Goda <yusuke.goda.sx@renesas.com>,
	Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v2 1/4] media: rcar-isp: ispcore: Honour requested
 bytesperline on RAW input
Message-ID: <20261216100147.GA970860@ragnatech.se>
References: <20261114-v4l2-add-nv12-v2-0-a3f5ecfd48d6@ragnatech.se>
 <20261114-v4l2-add-nv12-v2-1-a3f5ecfd48d6@ragnatech.se>
 <avrjjCYcqsQOzhvf@zed>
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
In-Reply-To: <avrjjCYcqsQOzhvf@zed>

Hi Jacopo,

Thanks for your feedback, and sorry for getting back a bit late.

On 2026-11-16 12:21:17 +0100, Jacopo Mondi wrote:
> Hi Niklas,
> 
> On Sat, Nov 14, 2026 at 08:55:16PM +0100, Niklas Söderlund wrote:
> > From: Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>
> >
> > The RAW input video device always overwrote the bytesperline requested
> > by userspace with width * bpp. The input buffers are however shared with
> > the VIN, which may use a larger line stride (for example 3296 instead of
> > 3280 bytes for a 1640 pixel wide 10 bit image). The dmabuf exported by
> > the ISP was then smaller than the VIN buffer size, and queueing it to
> > the VIN failed with -EINVAL:
> >
> >   __prepare_dmabuf: invalid dmabuf length 4042752 for plane 0,
> >   minimum length 4060672
> >
> > Use the requested bytesperline if it is larger than the minimum.
> >
> 
> This is worth a fixes imo

Ack.

> 
> > Signed-off-by: Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>
> > [Niklas: Use clamp(..) instead of if statements]
> > Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
> > ---
> > * Changes since v1
> > - Use clamp() instead of max(min()).
> > - Upper limit at SZ_64K - 1, not SZ_64K.
> > ---
> >  drivers/media/platform/renesas/rcar-isp/core-io.c | 11 ++++++++++-
> >  1 file changed, 10 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> > index b60b91f43d42..cc538e984aa1 100644
> > --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> > +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> > @@ -5,6 +5,8 @@
> >   * Copyright (C) 2026 Ragnatech AB
> >   */
> >
> > +#include <linux/sizes.h>
> > +
> >  #include <media/v4l2-ctrls.h>
> >  #include <media/v4l2-event.h>
> >  #include <media/v4l2-ioctl.h>
> > @@ -335,6 +337,7 @@ static void risp_io_input_try_format(struct rcar_isp_core_io *io,
> >  				     struct v4l2_pix_format_mplane *pix)
> >  {
> >  	unsigned int bpp = 0;
> > +	unsigned int bpl;
> >
> >  	v4l_bound_align_image(&pix->width, RISP_MIN_WIDTH, RISP_MAX_WIDTH, RISP_SIZE_ALIGNMENT,
> >  			      &pix->height, RISP_MIN_HEIGHT, RISP_MAX_HEIGHT, RISP_SIZE_ALIGNMENT,
> > @@ -352,11 +355,17 @@ static void risp_io_input_try_format(struct rcar_isp_core_io *io,
> >  		bpp = risp_io_input_formats[0].bpp;
> >  	}
> >
> > +	/*
> > +	 * Honour the line stride requested by userspace, the buffers are
> > +	 * shared with the VIN which may use a larger stride than the minimum.
> > +	 */
> > +	bpl = clamp(pix->plane_fmt[0].bytesperline, pix->width * bpp, SZ_64K - 1);
> > +
> 
> There is a (quite long) anlysis of this bug in our forge:
> https://git.ideasonboard.com/renesas-v4h-isp/libcamera/issues/14
> 
> and while the commit message of this patch correctly identify the issue
> it doesn't take into account any requirement (stride alignment and max
> stride length) of the VSP-X unit which actually does the transfer on
> behalf of the ISP.
> 
> We didn't get to the bottom of VSP-X stride alignment constraints, but
> the RPF unit documentation specifies a max size for the source picture
> stride (which is the SZ_64K - 1 value that is used by this patch).
> https://git.ideasonboard.com/renesas-v4h-isp/libcamera/issues/14#issuecomment-40317
> 
> Laurent suggested to get the VSP-X stride alignment and max size by
> adding a function (possibily a try format) in the ISP/VSP-X interface.
> 
> I'm more of the opinion that as the ISP-core, VSP-X and VIN are part
> of the same SoC it is not too crazy to use (SZ_64K - 1) here directly
> (maybe adding a comment on where the limits comes from).
> 
> What do you think ?

I agree with you and using SZ_64K - 1 is OK IMHO.

> 
> 
> >  	pix->field = V4L2_FIELD_NONE;
> >  	pix->colorspace = V4L2_COLORSPACE_RAW;
> >
> >  	pix->num_planes = 1;
> > -	pix->plane_fmt[0].bytesperline = pix->width * bpp;
> > +	pix->plane_fmt[0].bytesperline = bpl;
> >  	pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * pix->height;
> >  }
> >
> >
> > --
> > 2.55.0
> >
> >

-- 
Kind Regards,
Niklas Söderlund
