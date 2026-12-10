Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885604;
	b=I37L9v0jzKn5P1PsMq9HJLN/YRWE4nRa+4ff3Z8uWt0azRjJRkN4Vh+GMN7G12W0Tc3S
	 BtbMRPuo3YYRYPleD2JJoIpJ8sJIg+E46kayUC88gRqygBjUYu7HrnVMTAlTiGDvtnwa7
	 cD/iHDrOaPcnU0qlPQ8agQqNi7y95ZcapPGiGemP7jpNh16akuyv+AxvInM+OyuhKOuAu
	 4HVzfrQg4CQbu4Iv4jFVY8tWkLykNqDxZl8yHmyZU5yDjhtbYTgagN169dkEtlP2bZ9bB
	 huuOYRoq5PdD4EnPSUUbEfjpgdaH2Hb6W24oGobMgzrhR0494/uXbpn+0e/fvS7Njqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885604;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lx+3KLZ+MdSllxfagv5jL4v0q0Yf8PPEhLJBZBTC/fQ=;
	b=IAGjAp1F2mXEpH8++kKklSEfh1QS5TVnj4zZsOYuwvfWPOI+QqTlQfzdOAxNnjsGzjbE
	 2+KP9B3+pcZfdg4E/m3lPvzr+4f/OkXVC4mD083ryytMrPQd/7S9o4353NUbbEadUbGiQ
	 EkC1mTQ3bCSfsMAmmMKNl8M+ovcIlgOdT9PduHGsenYGktDdZFuT6NwmHQYABgGJrwxIR
	 TK3mLZZ/kp9g2I432yFq4/Wcb/37A9BHrKMvMMHGsL266kr+IRvbK0zR14KgtaOuF8IBp
	 +yQMXrQ6KzWopsVQoi1mRklPN4kLH9a8ermIiE755N5TANsgCLZk8FeaNdxUgWOrtIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dYhRvy5i;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3F9606A31A;
	Thu, 10 Dec 2026 06:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dYhRvy5i
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id DC51F270;
	Thu, 10 Dec 2026 07:50:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796885436;
	bh=IbSwx4QXMpnb6Hzq6jT9SvfiHYoQD34j8XJtggAwOmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dYhRvy5iYRomsubWxKGf5V1BYbeojPjgZryxLk5w/DgUxBBTujy2zZ17rFRc3mf+c
	 pHxc7OEceqAkFFHkpmQMha1yETR+85Ij4W9YRi5mMD3cEu3kpQQEjw4pmStXqn6znM
	 W8gjd5ZNQg+Z6Z5fnw1a87LRiBuK9u8sgEJyubhE=
Date: Thu, 10 Dec 2026 15:53:14 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH] media: rcar-fcp: Request the shared reset control
Message-ID: <20261210065314.GA1523100@killaraus.ideasonboard.com>
References: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
In-Reply-To: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>

On Sun, Dec 06, 2026 at 03:12:10PM +0000, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Several RZ SoCs have an FCP and VSP that share a reset line. FCP
> requests it exclusively, while VSP requests it shared. On RZ/V2N,
> this causes VSP probe to fail with -EBUSY:
> 
>   vsp1 16480000.vsp: error -EBUSY: failed to get reset control
> 
> Request the FCP reset as shared so both drivers can acquire it and
> the reset remains deasserted while either consumer needs it.

I've checked the start/stop procedure documentation for FCP+VSP in the
R-Car Gen3 and Gen4 documentation, and I believe this change won't break
anything (neither in practice nor in theory).

Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

> Fixes: b6b2f3d5779f ("media: rcar-fcp: Handle resets")
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> ---
>  drivers/media/platform/renesas/rcar-fcp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
> index 157d4d697571..ab5d792372ad 100644
> --- a/drivers/media/platform/renesas/rcar-fcp.c
> +++ b/drivers/media/platform/renesas/rcar-fcp.c
> @@ -172,7 +172,7 @@ static int rcar_fcp_probe(struct platform_device *pdev)
>  
>  	dma_set_max_seg_size(fcp->dev, UINT_MAX);
>  
> -	fcp->rstc = devm_reset_control_get_optional_exclusive(&pdev->dev, NULL);
> +	fcp->rstc = devm_reset_control_get_optional_shared(&pdev->dev, NULL);
>  	if (IS_ERR(fcp->rstc))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(fcp->rstc),
>  				     "failed to get reset control\n");

-- 
Regards,

Laurent Pinchart
