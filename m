Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416521;
	b=LIhfxakeK74V76WBSG5YB4PflyJdGc0xZc0N3mUzGmniwU2szBMN0TOgpkIxlqWY16Gl
	 x/RLiSN5bn+yHpac76+hMmvP05dFNhY8rDB4RJ+d27JhuamZz5C5qqgdo5ZWCQSss/GjT
	 zTU8nzagTqDITQaginybv5SpdVQavIe9KLbflutJV5eOAlg4Jj3ht/zhbfET0d3zDcIUX
	 JsAVBbz7AnskO9Fo22T7LIi/ffyzvUQ7rUVi7c+Q76E78bEq0qO9DZxN5y+UzEsEGk1t/
	 /YbdwvL71k/mAJMH57H/tPVOamS0YDrPsmLvCxVx7JSSDJ7JbdmpwLHfD4eJUQDXnYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416521;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ZPwVcKOng2LxjP4z5Taw6krlZRpATPnnquDb8nz9o2c=;
	b=TaolY5XC7cUULSeq/1eeWgicwp0zB/mZ1lP1yTHQA+hnOohelCpH3Fui3Ngbg1YMknE+
	 acFlalfv7/c8s8CPwFc7mSnjoonEIK1k7JSq/v1PCgv+FKwS6+QW/DdB9voip0r32/yGl
	 TvNnQ2L2pErKFcKolTDX+Tn1eMLViP8sB7/K9HqcE0QCVmZWAXnFAHnCjutrJ0CzA8VCT
	 RS/nzUQdFN33kdNOHjs56hBwjPrQ3/rID996q4cvuyuR29J1a5U9ZtVwUJ1V8RSFOHUbm
	 MH5kv7mlR4JcYHmEeQSIo8d7izKjB0yHDj19WNjE4J5kEL89cyghL4ZQ45BCmx7V5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=QYJV+d24;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EdYIxTUG;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD84606A322
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=QYJV+d24;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EdYIxTUG
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 9344A7A017F
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 05:21:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 16 Dec 2026 05:21:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797416518;
	 x=1797502918; bh=ZPwVcKOng2LxjP4z5Taw6krlZRpATPnnquDb8nz9o2c=; b=
	QYJV+d24tjYEsnq6MX6EpWqKiQHSRuPaUkuiU+TNDvk6yv28ZxcoG48sIMvAeiZm
	4a7SWSle8wPlweJM2d8Al2/80YdstiHrQpL5S+15lPWtpgJdBzzDKPKbeqiCT9NC
	KyvGsEkJDk+irQkGIOHZYQ52bh+X3TbSQELcyitObq9H0GaKU0VJidQhNjtJHv14
	Gtg+X1eq+0JxRedbVZFu3TAnVNHCKqK4aXJAZbzlkmpyIvMHQ1Ph7IT/arKoVdix
	Ygiru70iTceYV7nQw90D0DMtKlARDX2CU4Rzrn9RzZEhxLNezaO0FSHjeDoM0hjH
	YQZOZpp7K8NyTi3rppDZww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797416518; x=
	1797502918; bh=ZPwVcKOng2LxjP4z5Taw6krlZRpATPnnquDb8nz9o2c=; b=E
	dYIxTUGxj5fgTGNghFxctuWYR8eoIYbtbGVjKkbGiQy4DnBjPElgHkpA6uGC2+s0
	sVrDNuGeLN1NfuaLFAIT2iAynea38cJjJMe7xlo4PKLEvkXZOhMm/CUYpY/AISbn
	JB442OG9mo4syUe1KGo/PD+xUKEEUkCtifJ7+XXsIji99QR3PB7P4r5TYrKt2h6r
	NDOVoeTh5/W2KKQLL4ZVaow++qIcNUOCKW4XG2Fiiz67RTVj35d+JnL2cavM2Plj
	5vhKvO/L9d+2VHYATV1tExjsgNWUhOTf1xciq+AlaQW3h/YsSBcTcnUzJRZrqg01
	FXhe8lrSxzYKhN/G6sWoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797416518; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRlY2guc2U+;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:GC68wYNRpvi+8CakXHCOvarfX5Ij5QtSgqFx9qW0GN7AGjq
	bKy6LaoICtQ0cM7hHEXyWE5nmfYeApdPy6fMZArsFC8xQxs1+J6Jhr2Lj+c+Hd8T
	HsNUmPzNaMfLO1D0OvkqjAGvM5PF5UuRNjzTtjfCCJGvTE5cJmxkwMu57CaqFMbK
	4DHrLD5XUnUyxOgZIYAFoe5xvqWZaO3LMnmOenNb/1on6aC47vlHuTYv8uKKWWNr
	ebYAJDAcpE0wxyq2FmosDKFpY1P3gjKfkQyXNKKKb1qMkRGFukEQUVwN2aVxK6Gs
	KEh6YigMRUL1WX+Q1ZnULCHGmY/55EbfuwTYNVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4ewfDUYzLMtH8COInkPaqgXHtZYLbjZSYa6/BIe6i4I=:DRk8seHo1YNnnKjjuw3CJc+qAE5y687bD0TdI5/r0JQ=;
X-ME-Sender: <xms:RWYia5FJOmvxo-wcZgXmOPQxgWf13nLir7T3uh20y6WpSXE32Ampcg>
    <xme:RWYia2dqlMA2Ns1PTYOT_eqjsbRNs-6vmc4YnTGUe09jn-pkP66BDQ3ceb-ijQ_Kt
    Ms1KHWIO0ak0HM_d5oWSnVBZkeE9pb3yb2L0qiH25B0Rec70QfgyvC3Eg>
X-ME-Received: <xmr:RWYia6rlVonzHA9XciztkTmz4qyfvFm_QhMJ2dJcFzR5pHskWwsR2RaPdyzn1qXcIBKlkC3EJkxtekMWfj3eU8q75PCPgHo>
X-ME-Proxy-Cause: dmFkZTG23g4EPlP6EQffyFjQdZPSFiS/f4rUABr1SGR5C2ZX0VGhBgxzWBchKk9oewENFj
    KzXSJsoZlLWjpgz+Y2/zvr1BHh3CQrnW4ZK4/LifgQFEN1ESp9xnSC9zedaFKuxGGRutYd
    /pymLIQh09KyrPpNtPgpbNWC4YNX/My91ZdrHYlhl3EwWgyNUKIDqsM1OwZQPvW1OUgvSu
    c2a+RCP76S5HmQUXlTbm/h4SCa0dWYW5iW/2v/83ZgzVk//nRo8kWwTswAtJVGahyVpS3v
    /Ijn6pExu2U1Fk4CZttPABPXK5tFbrSPZd79TOQ9VWghBDQadQTf1wzeYS/EjaQPyRdDKw
    NR8q0mVs32TT8+OUnenZzcEj+8wbe0E+ysW46Ynt+upTh7SfxU8ezBr67bTo+z6S9wIpic
    R5jWFT+iTDBlzvgkOFjLCBdWTVkKHxzS9OfbDbyhlYvKAkxWBv1mN0aKhFsMEaLjix+QPL
    i9HERU3TzhuRoE5Wo6F+MUjUZSqmcvX5OXTlKC5g/WYlp3YWrAnmowGAfWjCbg6g5Jf0bT
    66hEfyxjGedLO2TEcawDG0Q+dt5Kn7A4qcFT59eg7F19/jVxOUn+a/5i/rA0GEcaZ1afBX
    TwzdjeIFd4Bb01uo/0bWt2EYc6WGkCVjiDmi2YLa29Gb7WLe6FgYztWK5noQ
X-ME-Proxy: <xmx:RWYia_ADeQOJerCB8n2E9pRK6FKLHtutA4-G1K8y_rmt5wxHG17GZw>
    <xmx:RWYia7duQHIrS2jgCQ1xi-vIrIuxB38MFC6A4GlizK0XJGd6p9gWfQ>
    <xmx:RWYia3stCbH7XLngu5JD5J1u4oNZrR8T-4wjltAO8_TRezBNH0mB9w>
    <xmx:RWYiayjqEtDbAQJyAsDki_2PmK5Om7L9AX9cLGiIsRcKTdMaGS0iqg>
    <xmx:RmYia3SldZJnv-GU68ihSkOR5_kmpGxH4KbZpzz-udbRTl_6AbXimGcp>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 05:21:57 -0500 (EST)
Date: Wed, 16 Dec 2026 11:21:55 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	=?utf-8?Q?Barnab=C3=A1s_P=C5=91cze?= <barnabas.pocze+renesas@ideasonboard.com>,
	Yusuke Goda <yusuke.goda.sx@renesas.com>,
	Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v2 4/4] media: rcar-isp: ispcore: Add NV12M support
Message-ID: <20261216102155.GC970860@ragnatech.se>
References: <20261114-v4l2-add-nv12-v2-0-a3f5ecfd48d6@ragnatech.se>
 <20261114-v4l2-add-nv12-v2-4-a3f5ecfd48d6@ragnatech.se>
 <avxfncW0vkr01pWp@zed>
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
In-Reply-To: <avxfncW0vkr01pWp@zed>

Hi Jacopo,

On 2026-11-17 15:39:57 +0100, Jacopo Mondi wrote:
> Hi Niklas
> 
> On Sat, Nov 14, 2026 at 08:55:19PM +0100, Niklas Söderlund wrote:
> > It is possible to support NV12M output by only outputting the CbCr plane
> > from even or odd lines. Enabling support for it is straightforward but
> > one snag around how the DMA-engine works.
> >
> > When the DMA-engine is configured to only output CbCr data from odd or
> > even lines it still outputs blanks pixels to the buffer for the line
> > where no data is taken.
> >
> > To work around this and still produce valid NV12 frames the device needs
> > to be configured so all blank pixels written to the buffer are part of
> > the line padding. In addition to also keeping the same number of padding
> > bytes as the Y plane.
> 
> To confirm my understanding:
> 
> The Y and CbCr planes have the same strides because:
> 
> 1) in 2/4 the line stride gets doubled for the Y plane and the stride
> is copied to the CbCr plane
> 2) the CbCr plane needs a doubled line stride  because empty data will
> end up being written to the second half of each line
> 
> Is this correct ?

Somewhat, but with the issue corrected in 3/4 this can be made simpler 
and no longer holds.

> 
> >
> > The DMA-engine is able to do this as we can set different strides for
> > the two planes and haw two DMA-engine lines (one with data + some
> > padding and one with only padding) make up a single correctly formatted
> > NV12 CbCr line.
> >
> > For readers comparing the DMA configuration with the datasheet this
> > driver takes the CbCr data from even lines, compared to odd lines in the
> > datasheet example. The reason for this is that if odd lines are used the
> > first even line adds half a NV12 line of padding at the start of the
> > CbCr plane. To counter this the CbCr plane would need a padding line at
> > the start of the plane which is not supported, or we would need to set
> > the plane start address half a line before the buffer actually starts
> > and potentially corrupt memory as we write blank bytes outside our
> > buffer.
> 
> Have you considered the following section of the chip TRM:
> 
> (3). Memory image on external memory in YUV420/LUV420 format.
> 
> Reading it suggests that the DENSE_LINE_MODE bit of register
> DMA_IMAGE_AXI_CONFIG can be used to avoid outputing empty lines when
> using YUV420 subsampling.
> 
> The documentation says the STRIDE value is halved from what is written
> into the register when DENSE mode is used. So you would probably need
> to write a 2*stride in the register but you don't actually need
> to report a doubled bytesperline in 'struct v4l2_pix_format_mplane`
> from risp_io_input_try_format() ?

With the change in 3/4 the need for adding padding at each line go away 
and this whole issue becomes simpler.

> 
> >
> > Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
> > ---
> >  drivers/media/platform/renesas/rcar-isp/core-io.c | 39 +++++++++++++++++++++-
> >  drivers/media/platform/renesas/rcar-isp/core.c    | 40 +++++++++++++++++++++++
> >  2 files changed, 78 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> > index 1c63194f6455..d3b302c5b66e 100644
> > --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> > +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> > @@ -768,6 +768,39 @@ static void risp_io_capture_try_format(struct rcar_isp_core_io *io,
> >  	pix->xfer_func = V4L2_XFER_FUNC_SRGB;
> >
> >  	switch (pix->pixelformat) {
> > +	case V4L2_PIX_FMT_NV12M:
> > +		pix->quantization = V4L2_QUANTIZATION_LIM_RANGE;
> > +		pix->num_planes = 2;
> > +		/*
> > +		 * The DMA-engine still outputs pixels for the height lines of
> > +		 * the CrCb plane. To produce a NV12 frame we must ensure all
> > +		 * these blank pixels are in the padding area of the frame.
> > +		 *
> > +		 * To do this the stride of the CrCb plane need to be half that
> > +		 * of the Y plane. The first "DMA-engine line" will write the
> > +		 * CrCb data + some blank padding, while the second "DMA-engine
> > +		 * line" will only write blank padding bytes. Two "DMA-engine
> > +		 * lines" will then create one correct NV12 line in the CrCb
> > +		 * plane.
> > +		 *
> > +		 * All frame data also needs to fits in the first half of the
> > +		 * line. The strict DMA flush settings used already ensures
> > +		 * this is always the case.
> > +		 *
> > +		 * Finally the NV12 stride of the Y and CrCb plane must be the
> > +		 * same and the R-Car ISP needs the hardware stride to be 256
> > +		 * byte aligned. By align the Y plane lines to 512 bytes the
> > +		 * CrCb planes hardware stride is always aligned with 256 when
> > +		 * cut in half.
> > +		 */
> > +		pix->plane_fmt[0].bytesperline =
> > +			ALIGN(risp_io_capture_bytesperline(pix->width, 1), 512);
> > +		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * pix->height;
> > +		/* Both planes must have the same length. */
> > +		pix->plane_fmt[1].bytesperline = pix->plane_fmt[0].bytesperline;
> > +		/* The CrCb plane is half height of the Y plane. */
> > +		pix->plane_fmt[1].sizeimage = pix->plane_fmt[1].bytesperline * pix->height / 2;
> > +		break;
> >  	case V4L2_PIX_FMT_NV16M:
> >  		pix->quantization = V4L2_QUANTIZATION_LIM_RANGE;
> >  		pix->num_planes = 2;
> > @@ -794,9 +827,12 @@ static int risp_io_capture_enum_fmt(struct file *file, void *priv,
> >
> >  	switch (f->index) {
> >  	case 0:
> > -		f->pixelformat = V4L2_PIX_FMT_NV16M;
> > +		f->pixelformat = V4L2_PIX_FMT_NV12M;
> >  		break;
> >  	case 1:
> > +		f->pixelformat = V4L2_PIX_FMT_NV16M;
> > +		break;
> > +	case 2:
> >  		f->pixelformat = V4L2_PIX_FMT_XBGR32;
> >  		break;
> >  	default:
> > @@ -854,6 +890,7 @@ static int risp_io_capture_enum_framesizes(struct file *file, void *fh,
> >  		return -EINVAL;
> >
> >  	switch (fsize->pixel_format) {
> > +	case V4L2_PIX_FMT_NV12M:
> >  	case V4L2_PIX_FMT_NV16M:
> >  	case V4L2_PIX_FMT_XBGR32:
> >  		break;
> > diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
> > index 5cd21134a2d7..76be90e78420 100644
> > --- a/drivers/media/platform/renesas/rcar-isp/core.c
> > +++ b/drivers/media/platform/renesas/rcar-isp/core.c
> > @@ -341,6 +341,45 @@ static int risp_core_config_output(struct rcar_isp_core *core,
> >  	/* For all frame capture slots. */
> >  	for (unsigned int frame = 0; frame < 4; frame++) {
> >  		switch (pix->pixelformat) {
> > +		case V4L2_PIX_FMT_NV12M:
> > +			risp_core_write(core,
> > +					ISPCORE_DMA_IMAGE_FRAME_MODE(index, frame),
> > +					1);
> > +			risp_core_write(core,
> > +					ISPCORE_DMA_IMAGE_FRAME_PIXEL_POSITION(index, frame),
> > +					0 << 24 | 0 << 16 | 4 << 8 | 16 << 0);
> > +			risp_core_write(core,
> > +					ISPCORE_DMA_IMAGE_FRAME_PIXEL_BITWIDTH_MINUS1(index, frame),
> > +					0 << 24 | 0 << 16 | 7 << 8 | 7 << 0);
> > +			/*
> > +			 * Pick CrCb data from even lines.
> > +			 *
> > +			 * The datasheet suggest taking the odd lines but that
> > +			 * would require padding at the start of the buffer to
> > +			 * create valid NV12 frame, or start writing outside the
> > +			 * buffer potentially corrupting memory.
> > +			 */
> > +			risp_core_write(core,
> > +					ISPCORE_DMA_IMAGE_FRAME_PIXEL_BPP(index, frame),
> > +					0 << 28 | 0 << 24 |
> > +					0 << 20 | 0 << 16 |
> > +					1 << 12 | 0 << 8 |
> > +					3 << 4  | 0 << 0);
> > +
> > +			risp_core_write(core,
> > +					ISPCORE_DMA_IMAGE_FRAME_STRIDE_COMP0(index, frame),
> > +					pix->plane_fmt[0].bytesperline);
> > +			/*
> > +			 * Stride of CrCb plane needs be cut in half as the
> > +			 * DMA-engine writes blank pixels for the lines not
> > +			 * processed.
> > +			 *
> > +			 * See risp_io_capture_try_format() for details.
> > +			 */
> > +			risp_core_write(core,
> > +					ISPCORE_DMA_IMAGE_FRAME_STRIDE_COMP1(index, frame),
> > +					pix->plane_fmt[1].bytesperline / 2);
> 
> Ah here it is halved!
> 
> We double the Y and CbCr planes stride (in 2/4) to accommodate the
> blank pixels (when using !DENSE mode), and here we halve it ? Is this
> because with 420 subsampling the CbCr plane is half the height of the
> Y plane ? So why doubling the value of pix->plane_fmt[1].bytesperline
> and then halve it when writing it to registers ? To over-allocate
> half a plane and fill it with blank lines ?
> 
> I'm a bit surprised that !DENSE is the default mode, as it effecively
> requires to allocate 2 identically-sized planes for Y and CbCr,
> effectivelly filling half of the CbCr plane with non valid data.
> 
> Do you end up with interleaved valid/non-valid lines in the CbCr plane ?
> How do these get discarded when the image is interpreted by userspace ?
> 
> > +			break;
> >  		case V4L2_PIX_FMT_NV16M:
> >  			risp_core_write(core,
> >  					ISPCORE_DMA_IMAGE_FRAME_MODE(index, frame),
> > @@ -436,6 +475,7 @@ static u32 risp_core_pix2bus(const struct rcar_isp_core_io *io)
> >  		return MEDIA_BUS_FMT_SRGGB12_1X12;
> >  	case V4L2_PIX_FMT_XBGR32:
> >  		return MEDIA_BUS_FMT_RGB888_1X24;
> > +	case V4L2_PIX_FMT_NV12M:
> >  	case V4L2_PIX_FMT_NV16M:
> >  		return MEDIA_BUS_FMT_YUYV12_1X24;
> >  	default:
> >
> > --
> > 2.55.0
> >
> >

-- 
Kind Regards,
Niklas Söderlund
