Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055596;
	b=Oi6HsNJv9QNYNhWW6abbs6/3TlUWDAdMIUQkAdFS6heUNVEis+PXFtn/wQ63wvWSl1eL
	 aXRNgwAswqAabXbZZ7TvwsaZFon7dlAw3zOLnnScS8Xv2zXJxS1CiAZ5lBrzI0yIxCpN6
	 TMg2ExdXGsPMFHSADAzQ9DJv8cHxMB7w36RicUgXy6ZFkOIU1Xz8GstmcE/J2Qbk4gTtK
	 UhnYiFjP85K+t7mM2UD3fD3z3PmRPUpcKl++F2MaslpHnV8e3BKT9t3nrPT2yXRW88iuy
	 D1VlrMHFyF9KNMkl9t75VGHP6w2yIKWJ4IOWqW3J8HC3uBWJmBs8fuYeuI4BLWbmeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055596;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=AVktTeijBgjPqLMDGes9QUmawagmTrP0dbevF7w93wI=;
	b=anbPKxDkv7GUoouw0kq17TpSchLDMkw81mwOi5prrfpfbmGxxXTh733lrVGY8udZhVdo
	 N4mcMs7i92h6wjtUi1Giwc09Iz5oTfTUHauCJT9jVSFIMdwfMZCVIt7rw6m2Cyfz3HxWN
	 j2uszaxPGWF1dlJPL3xFf26//f+mfEkMXle9UQVs0KrbVStMTg8EL4Q12kVRLroFPCWGT
	 +MnFkSojKywfXF54/Zu7UVMz4rMcwp8/1IGF1hJ1T7/GtV7WBGYbaS4eb1Ns8J1MZmeGT
	 /GNdqlsQkerzV7b84flpJWjDWHQNNrSiikKYcEwNGrx/XRBBhw/Gyv0GgC/KiGNidWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=Gk31o5hc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TsCXYhic;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6315606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 16:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6315606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=Gk31o5hc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TsCXYhic
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id 03C9DEC69CC
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 11:19:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 30 Nov 2026 11:19:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796055594;
	 x=1796141994; bh=AVktTeijBgjPqLMDGes9QUmawagmTrP0dbevF7w93wI=; b=
	Gk31o5hc3oFRmxDOn65Lsw52tntXD9US6fGurHbrcorVeHXSFuC+UTZCEPFEsDDi
	JWNOTr5aV1H2vRIjgz8HjJEpMX9pbzROun2fm6IZu3SpYTxSPe9xGsu5Fe1wVPvy
	hzXL22TyhNTYiQAV8x63ac7YebKqXCUrdC/ycigNC3YK3D3l52JmK9guM6dekGnW
	yOBHNX+T+SqHsMKovIrQBlD4/+Y57ROIJLmpjhQE99PMzFnWJIiz/nTc3eWRxV5I
	gD6lYZXuR9CC3b4OhMsH/idbC/2TArGBYJMMHrMF5bHQCRnLbklXaHfodG+ykILr
	AV9EEBT4TA1ic4tzjsB5qA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796055594; x=
	1796141994; bh=AVktTeijBgjPqLMDGes9QUmawagmTrP0dbevF7w93wI=; b=T
	sCXYhicNzCjmSVvNlXA+OfblUnbwuMhfY0tx2QuuQMp7eSf64MpemNvxhHBFaT1B
	zdVWr8AeHpfx/M4NMXvdYl/oC44AR4oKsNa4VN/qQ0kFh2Fl8O+XdrlILOs1aVIG
	j/tM5qg32GVpcYGMypwoADKek2AWM9dmaDhehR+r12FLeUNvQYZ2coJLY4Z8d8jA
	9ERqxpEOM/mYxeNT4eMXEop1FxN3cluIw/O4Lwed0joaYJPgsfBr0EV+YX3BwMWj
	8PplfwdN4nHm9tY0mkrdMpjHifBiA4HE7dRzeLl4lpq5aNqXA4TM6Y0GtqgOTd9o
	TLX/C0R4QPr23nCR3VblA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796055594; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:QejYKQ1dvrRKLkv3NijB+xCfXZFe331bbzu4wV0Z6jDvtqD
	D0Mm0q+5TkMzQWMPPD1O6DzJeJLe1VYW0CvwyVrJ9VYtda1vePFy0qhV6gidtha9
	66EWVsWYit5Ig6B/d9tBtAAygflL9eLOnoBo+SbaFjjHVEvDCF50KjWzoO9640Ed
	SfLDRGpQGlvHr9dVo30trRDubdrVT4zsPsOLT45mYyhpjVA/+0TadljtF7Bv/rb3
	D1TzFXEjFSk+VFK8zU3e+gI8KnHe2Tu6RQZAsBYtF/MqedqJTdCSRLJtWqInC8zJ
	6umOp1pVarmmE74L2BSEtrja949XpFHb3DIXfGA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JC7KUZXrpkijd60MFPUsaIsmPEx4JnA58nAcoBQwZwE=:MGBBHEiWVMBxwdxaocGf1SU6uYRjoZMtuuSHtXH+FTQ=;
X-ME-Sender: <xms:KqINa1C_7EJ6svzn_fEwfTiKiJGy1BatiiAHglGHgcYJ3-V0PP-Grg>
    <xme:KqINa3OW4Oc6FyruK5sS_jhfP10LwlITthfozIgM1S3qSmV1zPnuzNkEjWPqB1XzW
    L8C2bK4sYFaJPKNHmkXkcMQe2x38YQvyqIl7cl--qeHNi7N6bBf6pvK>
X-ME-Received: <xmr:KqINa6a7kjYGRFDlztmHyosrjEqkutiwBbaecvBkPPpqKr5eVdfE8tOtWXBHbVjgN6xncnUy0Bg6zOrbmJsKtsDQmoybyI4>
X-ME-Proxy-Cause: dmFkZTGeShCpQkRHfBtQNCd3TdW50ZH0WoxAu7UZWMGdXfpfzYRDg3gTDthlrbJgFm/Wh6
    GVtMfUtqfz8x5Jke9m7e9Yj8ALS65hcJcVakKom3TSqk8JDsvbPfgyuFchnMJVxkf6/1sG
    m2yYuSgUH+AuC4R+bm6+eeyqjlYOsiT+W90NnMf9ftA9zfxuFDn2c6W4ylBRL4wHxg4fIV
    1zbcGmtZnDpkhDUEQ7ZuVidHmzEOHhl8HlQt2DFlMKG6dgJza3rJ3C/UxykJKU2IcuW+lK
    Vm87WLH0ubW0XAGrIpYRV5QI6ccH44Op6n4B6B94ve2JtT5pcY4/4SC4iIWIhqPGSggrKl
    pFVY/SW92ioMU1pNK4vVNtKFEJ1bgrzEzaSlzCkP5DFc+Kp2Xyj69x1HibDRhg8S/E1rLG
    Mi/uFdcNLC0yut23ik4851iY7Slq8cIBO9cZfbKXOAm8i8pbLP2QtccenRnl2NYjqhVY2G
    XaHWiYvqkHUsFiFbaNMdR4/7SgjUMT7wbZLwfRNTFWyose6mFEzxdQinoBqBpjT5/4iBLc
    EuHbVHhK9dvSATdMGQhzIZLQKjgzoX28QwnCZJOhg4gsfWqwq5aI1jS4MjOT/KXHyB7Ye/
    EptVnBfYk3ZShZG8UJIJS9bJyYVTUFvTcaogiuw5cz6Fn6X2AYuWtjDxRGbQ
X-ME-Proxy: <xmx:KqINa2t5BubaMFTkcLcnGpWGKtTosGuyQAz96xeXcCvaQ0dpQjmAOg>
    <xmx:KqINa8Oj8eDuMoxTt3_ICsvr8sl8yoVgnLdgzZ0tHzLqezFUtDJ_EQ>
    <xmx:KqINa94K-IC0w02BfIZplk4ur3GjNtjvR6mB_yqesN6A3YQH2u094Q>
    <xmx:KqINaySLEFoAZV6WbqRxAGgafM3gf_rwKLyeJskwYDDsDMTXRSnR-A>
    <xmx:KqINaz_pllTJPoCOy7bM6UOB45ai87PdqeD2lRbFq2qkg4OH5WuhPcUu>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 11:19:54 -0500 (EST)
Date: Mon, 30 Nov 2026 17:19:52 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	linux-media@vger.kernel.org, Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	=?utf-8?Q?Barnab=C3=A1s_P=C5=91cze?= <barnabas.pocze@ideasonboard.com>
Subject: Re: [GIT PULL FOR 7.5] RPP-X1 and R-Car ISP updates
Message-ID: <20261130161952.GC3157946@ragnatech.se>
References: <awlZPM4gs5Odo-Ca@zed>
 <f5dc7705-bef4-48ed-9d21-09cbef2a125d@kernel.org>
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
In-Reply-To: <f5dc7705-bef4-48ed-9d21-09cbef2a125d@kernel.org>

Hi Hans,

On 2026-11-27 15:20:33 +0100, Hans Verkuil wrote:
> On 27/11/2026 11:24, Jacopo Mondi wrote:
> > Hi Hans, Mauro
> >   please pull
> > 
> > The following changes since commit b4e3c4b6a36fd76f57bf3e48638f68ddecc54ba4:
> > 
> >   media: v4l2-ctrls: set handler error if array allocation fails (2026-11-25 11:31:43 +0100)
> > 
> > are available in the Git repository at:
> > 
> >   https://gitlab.freedesktop.org/linux-media/users/jmondi.git tags/pr-rpp-x1-for-7.5
> > 
> > for you to fetch changes up to b04e4008c452c5a5e5aa7e9a25cd176417de3ea8:
> > 
> >   media: uapi: Add 28-bit bayer media bus formats (2026-11-27 10:43:23 +0100)
> > 
> > ----------------------------------------------------------------
> > Updates for the RPP-X1 and R-Car ISP for Linux v7.5.
> > 
> > Add on top the introduction of 24 and 28 bits MBUS codes which will
> > be used by the next generation of R-Car ISP.
> > 
> > CI pipeline:
> > https://gitlab.freedesktop.org/linux-media/users/jmondi/-/pipelines/1805304
> > ----------------------------------------------------------------
> > Barnabás Pőcze (5):
> >       media: rppx1: lsc: Fix and use LSC_SIZE_VALUE()
> >       media: rppx1: wbmeas: Fix uapi documentation
> >       media: rppx1: hist: Adjust configured LAST_MEAS_LINE
> >       media: rppx1: Move register definitions to header
> >       media: rppx1: Update shadowed registers
> > 
> > Niklas Söderlund (4):
> >       media: rcar-vin: Return unused buffers correctly
> 
> Dropping this one as per my review.

Thanks for catching this.

> 
> >       media: uapi: Extend bayer media bus formats table to 28 bits
> >       media: uapi: Add 24-bit bayer media bus formats
> >       media: uapi: Add 28-bit bayer media bus formats
> 
> It's fine to add this, but only if there is also a driver that uses them. It happened too
> often in the past that uAPI elements were added, but the driver that uses it never materialized.

I'm working on the driver and thought I get it out of the way ;-) But I 
can include it with the driver posting too if you prefer.

> 
> So I'm dropping these three as well from the PR.
> 
> Regards,
> 
> 	Hans
> 
> > 
> >  .../userspace-api/media/v4l/subdev-formats.rst     | 596 ++++++++++++++++++++-
> >  .../media/platform/dreamchip/rppx1/rpp_params.c    |   3 +
> >  drivers/media/platform/dreamchip/rppx1/rppx1.c     |  95 ----
> >  drivers/media/platform/dreamchip/rppx1/rppx1.h     |  92 ++++
> >  .../media/platform/dreamchip/rppx1/rppx1_hist.c    |   2 +-
> >  drivers/media/platform/dreamchip/rppx1/rppx1_lsc.c |  34 +-
> >  drivers/media/platform/renesas/rcar-vin/rcar-dma.c |   4 +-
> >  include/uapi/linux/media-bus-format.h              |  10 +-
> >  include/uapi/linux/media/dreamchip/rppx1-config.h  |   2 +-
> >  9 files changed, 719 insertions(+), 119 deletions(-)
> > 
> 

-- 
Kind Regards,
Niklas Söderlund
