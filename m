Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054366;
	b=27OzIZI6yBRKAzBC5IHIzVFuWtlKQ8AAbBYzCM5Cdzc9mvxK01NB6ie4esvFIMlMX/vn
	 5KiKbGC91lFi3krpfEjHBhRxl3cBt3ZAsO7Ew1jEuZyok5qfcAyv8SiaAVt0Iufg1QoKU
	 ZxtkmyUDrY2QGgvXUsKTmqzmsb6vG+AlpSE4sYB1WI8NsY90tRNQcltexZJ4/ZSD4L66c
	 jv4tt2HL8NdKa8nw2FFMvvop6JSri8O9NsntyNdQT+g99EoXsZ49Ob6FBPC0gTg5lzzlL
	 UShjdaO0UnuCWrhGaxYIIeS1OIlDKHP8qupp50a4z7J7VbYfrpAPET+PF529nbZ0glg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054366;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=vfQo1/sUcGikHPvcypAUitaSqFxpZfcrU54GL0UZr10=;
	b=sXBGjakDdtEnzSwAHEIAer23xQ7hNDKtv68KlEjEd+HFw5sgmHDetkVy2uFQ5gY8dBB+
	 Y1RwBwf7WK1vXeMyGiPeLoUMN9Rg3EQOLDT3iCOXKzptFDqfvM1JHxvFyDYvrzaBuf9nJ
	 YMgRKKjunXVDYz7ELemFtleZ1jSxSbC+00l4Xm2kBXJuuiqU8rbl/M0Lt9LHU/IHI5ocN
	 k6YHUrSoNdn3ehxMOCnghuoY68WdsN2OjJsI2InO6FvAxPYcVB/xXTE6abgljd5p4u/Xv
	 Z3+BWJRVH3CZLszpIBITccOIzIDow22gb+IZvwo/wk2MDNddFALfHHsc+GIllO/1kYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=ouCmhBQK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="fgCwQj/g";
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88975606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88975606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=ouCmhBQK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=fgCwQj/g
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id B75A7EC2067
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:59:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 10:59:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796054364;
	 x=1796140764; bh=vfQo1/sUcGikHPvcypAUitaSqFxpZfcrU54GL0UZr10=; b=
	ouCmhBQKSfm6PwVYzhfcQA6mjpTHzZM2c1xtvpFko6NdyHSUDJy8qSjOWQzTH9AG
	HDP24VZ8lzTebWBCOrzaXa5MjlMSC681iMo0AxgmyVsVjSR4DMQfvyH8PKmYVKd8
	RBjTQOxpfngm8JT4INjQKLteyPzhm3jrDv2ZA4Hb1d/Yu/yZrWzzOTEHt2CWUGyf
	vJ/XLlACNuxCa0s9pX5O+2507DTVifrUuyw8lRR4QZl3QdbkLzAPvz9KIswPqh/W
	JMLTTi1T/M+LQY+gEXgRuoqNVBV+qCZ9xLjTzjIJx+2aROc50H1j3VTpQS/VNGtw
	cHlkn8BzutefmEAv0ADllQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796054364; x=
	1796140764; bh=vfQo1/sUcGikHPvcypAUitaSqFxpZfcrU54GL0UZr10=; b=f
	gCwQj/gK4B4MGqNcTDXb2F50H5kbnIr10x70Gw3Tg5fXTOeHleCBDiLTCmymMe4l
	Na4ZKcxdIB70gk6SyAl2vaZjEwl2MWWmRVKnr5pju3lfzEHUYYdJQqBQc8xGjfvJ
	wgyPqjooc8gknxAt+aE4zDAKd2sEcgip1iuf9WzdiQy0Njpk5fxy4u4plOHztfCf
	BZVK2AxDAHYSjdeGxewthTg2wnZOXVCt73CQY/MggPsrbhvdjRrsrgd/ppFdIPZS
	MCBT9CsTRxRBmeyUq/NVZJ+XfihSA5/JNrfBvO0XVxEJ9IjI/BMuZf/yHabjtG0j
	p5VN0UbLtJ3KrTftUPEJw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796054364; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRlY2guc2U+;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:mbSH8WfDOzSXKIn9DKzaKMvCQftsLPzUt9Z0/oZk4/r25es
	ORPzOfZum/000hUPed6Vgt81AQ5Zygv+E1MBA6EB4Qbkl3aQ2a/aVLADmmZExeib
	ZaECQnY2i3dAJk1Pnkja9IAEp0IexShlmEqfm0Y4g9HMKyyM+8YvDs8/8l8ubo/d
	1IotlSDOwCb8esZdeJFXkwGgVwPJCOKZE508+Hmua3Qz7sc+YIMx4//NyI4dM1LW
	dAkhYuR10C+LPOgTF0fabyFeK0TLs1ITGHPi4lWy9PXvYcM6WN5WV2hJ4CbYUUXI
	IXENDHCrSjKhVfY7xEgzfI7jiYN8w86n3lOpLDw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4PC+syQhwyfS+NuD+crWOZi1c3Rh8WI+8X2RJBAIXAI=:kQeaW6+tZFjkdKOqkO8yKNewACrYgWgttgmU/EDdxbc=;
X-ME-Sender: <xms:XJ0Na0liL8xUV8vudcgosUIIQLdxJ-rkVm2K5IlNZLwuHITj1rY6Aw>
    <xme:XJ0Na_1sfkx_f4xHNhH3H5I45UJFNOG9OmxSfPmSS4yTB_Ci6bNLOQDmFvQwf7K8l
    HU3fdJOGNQWU6CZJ6KQod0-ekNzlGLZ5MAwyZkyjjhkICrqCkJVc0IJ>
X-ME-Received: <xmr:XJ0Na00Gv4koWwfr5ND1duMXJMviiijhLbojib6NASJjL_MATumi1htllYdOh6bWlKZSn66BtmNo7wssA1-BLHmtilWK9kk>
X-ME-Proxy-Cause: dmFkZTGu8yskZbE1Y/25qykPk4+9/e86tBCx5oNCoNaDuYk9+CoExgp4TXIAq4LnT50u40
    l7wW1aXpjMS1hyj8RsUAqHSJ/HYnyO2ZI7VkE6/SOwA3HvPytnBZUoeB+R0u+ryi8LSL6D
    NX5GVST2rO28m2+qRwqGfcXLGIi1ZnDswNnz5E8XlLONs/qq9fRY24AW/IH/+0DtGDyliT
    EkKcC5TuURUI+sTiMDsqFBlHQHvuPKRCnCCxDGklKvS4RCAH8+1XQlwEwnh3UTelap7isX
    IQTp4FSRL1J39+FC/A68zgV13zwd8W6Gv/5BdzMoRjDZVFbmD2T6+dXKZPj1B/GBZsSGZ9
    pKepK3cPcvgJ4tNJp+bidmhaqxtigRiSdQFY1Izlveo4OYRaya9KUVhk/s20zwhHNSjLC0
    TGCZ4mBcoyU66bShfkbIQL8HdHX+QRAGDEUZkXWdP0XO0jqf832X0rPJLrXyjht5Wbto5f
    34Wvokhn3dZ1T3355L0qAQRYjKfCpHFzsVxb3eyRo5QYKyWk7LGNQSEUsdgvQ8LNfr5kWY
    MIz11kRugsXTVOes7z13kj+U7Zsf/fWFvrnOjMcPzCI0u8avPnBns0W52cfO3AcjoBhPzW
    GAq5erzrVi2VTz12UHRl5R6RraYhg49MEkky1L8jFNnFiTSU08vqR2UPmhjg
X-ME-Proxy: <xmx:XJ0Naxq9rg3YswMnMtScUm_91fMTvuOpo3le7Q5eox5b0wuUiZHSwA>
    <xmx:XJ0Nawi1YThNk87mAIrt7vouKHyP-vSkUKAxx3DBYSdjJlQDHcXXUA>
    <xmx:XJ0Na9_5K6sgoqeXthI47e7brtGgme0-yJBUsZJJy123UVBO8ogk9g>
    <xmx:XJ0Na8XtS6GuVYVOABgoYeW8dofKx2s3TL8qTX_moPSMnUYUH6yD5g>
    <xmx:XJ0Na_c6PtCn85LnEeoN8f9pSVTUOsqFMiVgJN12cn3iBRnuaTfrTnmr>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 10:59:23 -0500 (EST)
Date: Mon, 30 Nov 2026 16:59:22 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] media: rcar-vin: Return unused buffers correctly
Message-ID: <20261130155922.GB3157946@ragnatech.se>
References: <20261121-vin-fix-vb2-v2-1-602a3d876853@ragnatech.se>
 <e44f2383-0a7b-411c-ba42-5f19156d2a08@kernel.org>
 <awmU8zyMfRN9teIr@zed>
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
In-Reply-To: <awmU8zyMfRN9teIr@zed>

Hi Jacopo, Hans,

On 2026-11-27 15:47:59 +0100, Jacopo Mondi wrote:
> Hi Hans
>    thanks for checking
> 
> On Fri, Nov 27, 2026 at 03:17:44PM +0100, Hans Verkuil wrote:
> > On 21/11/2026 12:54, Niklas Söderlund wrote:
> > > Unused VB2 buffers should be returned with state DONE not ERROR when
> > > stopping.
> >
> > Why? With 'unused' I assume you mean buffers that have no data in them, i.e. they
> > have never been used to capture video.
> >
> > So ERROR is correct for that. The state DONE is reserved for buffers that return
> > a valid payload.
> >
> > It's standard behavior to return any unused queued buffers as ERROR when we stop
> > streaming. That prevents userspace from trying to use their contents.
> 
> I probably mis-interpreting the:
> 
>  "I/O returns to the same state as after calling ioctl VIDIOC_REQBUFS
>   and can be restarted accordingly."
> 
> part from
> https://www.kernel.org/doc/html/latest/userspace-api/media/v4l/vidioc-streamon.html
> 
> (also because I now understand a buffer with FLAGS_ERROR is safe to
> requeue according to
> https://www.kernel.org/doc/html/latest/userspace-api/media/v4l/vidioc-qbuf.html#vidioc-qbuf
> 
>  "It is recommended that drivers indicate recoverable errors by setting
>  the V4L2_BUF_FLAG_ERROR and returning 0 instead. In that case the
>  application should be able to safely reuse the buffer and continue
>  streaming."

I had a similar understanding but I'm OK dropping this patch. Thanks for 
looking at it.

> 
> >
> > Jacopo, I'm dropping this one from your PR.
> 
> Fine, thanks for checking the PR!
> 
> >
> > Regards,
> >
> > 	Hans
> >
> > >
> > > Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
> > > ---
> > > Changes in v2:
> > > - Link to v1: https://patch.msgid.link/20260828-vin-fix-vb2-v1-1-97eb1f4f75c9@ragnatech.se
> > > ---
> > > * Changes since v1
> > > - Fix unused buffers returned in rvin_stop_streaming() too.
> > > ---
> > >  drivers/media/platform/renesas/rcar-vin/rcar-dma.c | 4 ++--
> > >  1 file changed, 2 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/drivers/media/platform/renesas/rcar-vin/rcar-dma.c b/drivers/media/platform/renesas/rcar-vin/rcar-dma.c
> > > index 5e515d16c164..d3d1af47f8b1 100644
> > > --- a/drivers/media/platform/renesas/rcar-vin/rcar-dma.c
> > > +++ b/drivers/media/platform/renesas/rcar-vin/rcar-dma.c
> > > @@ -1434,7 +1434,7 @@ void rvin_stop_streaming(struct rvin_dev *vin)
> > >  	for (unsigned int i = 0; i < HW_BUFFER_NUM; i++) {
> > >  		if (vin->buf_hw[i].buffer)
> > >  			vb2_buffer_done(&vin->buf_hw[i].buffer->vb2_buf,
> > > -					VB2_BUF_STATE_ERROR);
> > > +					VB2_BUF_STATE_DONE);
> > >  	}
> > >
> > >  }
> > > @@ -1449,7 +1449,7 @@ static void rvin_stop_streaming_vq(struct vb2_queue *vq)
> > >  	dma_free_coherent(vin->dev, vin->format.sizeimage, vin->scratch,
> > >  			  vin->scratch_phys);
> > >
> > > -	return_unused_buffers(vin, VB2_BUF_STATE_ERROR);
> > > +	return_unused_buffers(vin, VB2_BUF_STATE_DONE);
> > >  }
> > >
> > >  static const struct vb2_ops rvin_qops = {
> > >
> > > ---
> > > base-commit: aa0f4c41d4870a18e65772a1817af16427200371
> > > change-id: 20260828-vin-fix-vb2-28e1bb24a618
> > >
> > > Best regards,
> > > --
> > > Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
> > >
> > >
> >

-- 
Kind Regards,
Niklas Söderlund
