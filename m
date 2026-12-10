Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906819;
	b=0NqOFX5ES1kXkTyKNSSMYxt0KQQWUMdyQujf55gB5PSfE4BfA2ZO665P2fShZVGFiTCc
	 X66uprHjEYKnKNn6BmjV6ByF9RBecTSI2hgxFfUtTZMGxTOfV8BPNCYZva7mq48n4QU3f
	 DKjOU47W/NaTy9tYVgE13LgUV33yEnradNlAYgOopxKvV9qZTCZB2NPa2uKXamvXXXhln
	 IUK6BMfanxCGN3b3NbVhopBVwp1LE7xD6bRUttG6qhdgj2576QRvQKwghT59GdX/pHQdX
	 70ShCzM/rx53KLn8OUWp/ggvB8R+vswGYjxebqp+gXZFFr0L1zHkUk4HziYlZTB3W2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906819;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5pLdajf/4Zb5sfmpDl9YeiMTXwK7b2uk2lFsrE/V/CI=;
	b=aGDo7mOmUspnSATiTTRV8oLUPrencxoMhZfPhNieKmhQFdgtTSNi7KEnJkTgOiCJrApN
	 qem0kMOXKDYTzTV7l9VF7yKaHcH5xi7VtJQvolSGzpFWxTuix2B6Ya3Un59CigZiGShCu
	 9kgLBtsq1WR6OzdX45SMuEgWzAZVbhRvc2TEq+Y6CIlqr0mlQJlQuCotg+xFU3ivMZpEP
	 CpYMbZcsh9wK0jhqRkf5NqzyEscSyh/AcHiFEpdWj89jgSHPHUzYA6Qtcl77WWXU+enqt
	 VFHIXL0JgD6GNR2jpSnLfBnmht8SNXmbMgqfPhQA3XyL4Jhl5DukT54FLw8iKbbLlOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HwrmF7j+;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA59606A330;
	Thu, 10 Dec 2026 12:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA59606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HwrmF7j+
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 49B4A227;
	Thu, 10 Dec 2026 13:44:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796906651;
	bh=KDHMEtvd2Yb+rPFSp/phMEh0k7nYFvTCew145GRMU8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HwrmF7j+NUd23glKOUxiexvQIlkaPx5sUN+/bEnVAuMQx/j1nDDwj3DqsDCj217rI
	 Ua0oi/eyTKDG7MgtNucN3+fTfzR1qiuvZSyC3AUCX/D5/WfZp68QozUP7UbrZN8GtN
	 9ySViXK6MxAuQwo7Mz9ODEh/+13LnrHN8SZlqA5M=
Date: Thu, 10 Dec 2026 21:46:49 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Prabhakar <prabhakar.csengg@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH] media: rcar-fcp: Request the shared reset control
Message-ID: <20261210124649.GA1668597@killaraus.ideasonboard.com>
References: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <0526650f7b02f0a0a3c81792eae48e4a900f4725.camel@pengutronix.de>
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
In-Reply-To: <0526650f7b02f0a0a3c81792eae48e4a900f4725.camel@pengutronix.de>

On Thu, Dec 10, 2026 at 11:57:11AM +0100, Philipp Zabel wrote:
> On So, 2026-12-06 at 15:12 +0000, Prabhakar wrote:
> > From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> > 
> > Several RZ SoCs have an FCP and VSP that share a reset line. FCP
> > requests it exclusively, while VSP requests it shared. On RZ/V2N,
> > this causes VSP probe to fail with -EBUSY:
> > 
> >   vsp1 16480000.vsp: error -EBUSY: failed to get reset control
> > 
> > Request the FCP reset as shared so both drivers can acquire it and
> > the reset remains deasserted while either consumer needs it.
> > 
> > Fixes: b6b2f3d5779f ("media: rcar-fcp: Handle resets")
> > Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> > ---
> >  drivers/media/platform/renesas/rcar-fcp.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
> > index 157d4d697571..ab5d792372ad 100644
> > --- a/drivers/media/platform/renesas/rcar-fcp.c
> > +++ b/drivers/media/platform/renesas/rcar-fcp.c
> > @@ -172,7 +172,7 @@ static int rcar_fcp_probe(struct platform_device *pdev)
> >  
> >  	dma_set_max_seg_size(fcp->dev, UINT_MAX);
> >  
> > -	fcp->rstc = devm_reset_control_get_optional_exclusive(&pdev->dev, NULL);
> > +	fcp->rstc = devm_reset_control_get_optional_shared(&pdev->dev, NULL);
> >  	if (IS_ERR(fcp->rstc))
> >  		return dev_err_probe(&pdev->dev, PTR_ERR(fcp->rstc),
> >  				     "failed to get reset control\n");
> 
> I think this may let us run into the shared reset bug reported in [1]
> (and fixed in [2] for GPIO resets only): shared resets are not properly
> locked against simultaneous deassertion if the reset controller driver
> doesn't set can_sleep, such that the later deassert may see the
> refcount already incremented and return early, while the earlier one
> still spins around in __rzv2[lh]_cpg_assert().

I think it's fine here. reset_control_deassert() is called by the FCP
driver in fcp_pm_runtime_resume(), which gets invoked from the
pm_runtime_resume_and_get() call in rcar_fcp_enable(). rcar_fcp_enable()
is called explicitly from vsp1_pm_runtime_resume(), which calls
reset_control_deassert() first. The VSP and FCP reset deassert can't
race. The situation is similar for reset_control_assert().

Can the two devices be runtime-resumed concurrently in other contexts ?
Maybe at system suspend time where the PM core runtime-resumes devices
on suspend, can that ever run in parallel or are all devices serialized
?

> [1] https://lore.kernel.org/all/20261010084058.2365291-1-shengjiu.wang@oss.nxp.com/
> [2] https://lore.kernel.org/all/20261019055301.3234571-1-shengjiu.wang@oss.nxp.com/
> 
> Setting can_sleep in the reset controller driver would enable mutex
> locking around shared reset control refcounting and ops, but that
> requires that no consumer operates on shared reset controls in atomic
> context.

Setting can_sleep seems to be a good idea regardless.

-- 
Regards,

Laurent Pinchart
