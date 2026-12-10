Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900235;
	b=NfgPNGz+oW6ueqLOiJYtzmwsVm/BEqyoi8ksFcfJ0JHYxAoNDm4WbcFc2XbWGGapGity
	 BKVU1cTmX0k3tuY2s3sxN8zvIkU3lP9W/6diXSG9rkIdjJDOKj+ltlrctSFM59Aq9ZJvG
	 RxdReekCtYXhz08vzoWLNoq0gPdbUvxIIpF2pil9vQSx0Q41CAnnlsbUrS0b9nbctNKlP
	 JcgbB2P/Gy+6zk2ClOa4KaTaAWPcX892WNt1YEbglpkjxpHJybMDUZTw9//MYvYkcv7E7
	 ib4ooP0wbhGtJ6067v13OcgdDB62d4s7674CrYatKu6cpmNIvbLYPyw27BxHaJHCaPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900235;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=0eSkwu2jZR/g/lTQhMf3gC2Zn+iVEtlmRR1Ud81sp+U=;
	b=bqQq6Rjb7Qe9Vp57UGu/AQqPSeF1qpMRVB9s29T45t8fGiNrYk+MLkPP/bjhxoAe9vwh
	 /uutNMj3K5Gwq8BKzKuuyLs0QW67H5vg6LRo+/n9dpr3pxwWBb2hCNZfBLzLEabmGXeHv
	 uHYqQ/eWnKi0NyLZhFRVtYcrJQnDdZisFebXMA6X30OQ3/NbOiaoTiX95HHZyZ/cCF5cF
	 HgYxcMEmiW0C4GKfbk0DRormuRT4uorFdSEPtn63JNDMkMx9Vnuf0apr415qYl6e8vipg
	 R+9wvHKAM/sc7daA5d4x+bi5fvTmPbbcA5ZU6Og/oaaZtv0nk1Gd1+C7VHcDR9CKRrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="R2JRw1/z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67202606A31A;
	Thu, 10 Dec 2026 10:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67202606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=R2JRw1/z
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 12EC8200F45;
	Thu, 10 Dec 2026 11:57:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796900232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0eSkwu2jZR/g/lTQhMf3gC2Zn+iVEtlmRR1Ud81sp+U=;
	b=R2JRw1/z2170J3OTto/tkOEdD14Sv0CNILvWvUO4ddLrc1ZM4a2rUispMoyFIb8syP1EM7
	cjOoPWguxnfLTmBLRCHoxrYDeAUIldpsQWshg856mu6UgzYeAFIJyCioDlZReIFDJvzAtF
	EmxZFtVgqcncvFE3g++TT1vEP7+q2FAAk1Hc5/l2vVvc49PD2YO3NQ/V8eaO6x//fxVODL
	goSNPT8yH/wGbocZZpZKlTS9QwegF9CL3F0Jbmnr3dB7aCIOEl9B6qa4a2nSdxa4hvIKFS
	KcuzVFv7a1X9qnsp2xSa5vH47awT0yp1s14eVo/JHjeqX23PG4zKtph/7An6MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796900232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0eSkwu2jZR/g/lTQhMf3gC2Zn+iVEtlmRR1Ud81sp+U=;
	b=HpM+Qv0zkxcaKdRYQ7yRPZfWjrI2+RdJyRjfWYZJpekraGTYkDfd43lBuP8ohl5f9bZIEw
	FULIH0HWQxCkRfw48avCdxnls/dgNATpj0yhmGFpsXdghh2Sr5+ulJeAXO3/aWnXn86h1Q
	DlkQMkMY5VRQ8x63sJ/5yq25cFRCxP3xJ0eTqwdsYJUrTy5hWxGgmBf3INhWJZVAedR6pH
	TcQmb5YnPTx+hMBdBK3hkTHcqXM3QBimLO8i6oT7gUg/RaoUVtJaLZEP/BDGiPAQgMnvTS
	Z1y5CbslubyYWAePOcwl5TMfNcHCSjxw/8x+Fo082ZimuPWki6wuEj8r1ldJjQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796900232; a=rsa-sha256;
	cv=none;
	b=CSEP9iflvA4gX0ADcU3HlyVTzO+LgnGUl7OfwqNUJ7rdSP6JZc/ERH9D18te+hdoGnAtjr
	noCEDNNKsnWlreARMz1ZZ8+8bdkZVQE0mqD9XB5itr2IZIpMdFH+b37ftMK4nUZK4vHKd7
	QRkN6HsgcB13KDGcuKUAz8Qn+QG7xtq3HQHaAKQkfeNhTmHRzXofV8fM46aO0oFndC4naQ
	2JFy5pNSQMw06kefK7HZngvnH1D4GHKmQiGRq+joAE+TWopM07pyvGemEe9zKJ56OtUYaY
	kQ23yE1qDRwuE1lCzr0yJiGBaN7xTRoinm0EJvnasrR+71dZrxt4ulCs5f/MYQ==
Message-ID: <0526650f7b02f0a0a3c81792eae48e4a900f4725.camel@pengutronix.de>
Subject: Re: [PATCH] media: rcar-fcp: Request the shared reset control
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Prabhakar <prabhakar.csengg@gmail.com>, Laurent Pinchart	
 <laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>,  Geert Uytterhoeven <geert+renesas@glider.be>, Magnus
 Damm <magnus.damm@gmail.com>, Paul Elder	
 <paul.elder+renesas@ideasonboard.com>, Hans Verkuil
 <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 Prabhakar	 <prabhakar.csengg+renesas@gmail.com>, Biju Das
 <biju.das.jz@bp.renesas.com>,  Fabrizio Castro
 <fabrizio.castro.jz@renesas.com>, Lad Prabhakar
 <prabhakar.mahadev-lad.rj@bp.renesas.com>
Date: Thu, 10 Dec 2026 11:57:11 +0100
In-Reply-To: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On So, 2026-12-06 at 15:12 +0000, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>=20
> Several RZ SoCs have an FCP and VSP that share a reset line. FCP
> requests it exclusively, while VSP requests it shared. On RZ/V2N,
> this causes VSP probe to fail with -EBUSY:
>=20
>   vsp1 16480000.vsp: error -EBUSY: failed to get reset control
>=20
> Request the FCP reset as shared so both drivers can acquire it and
> the reset remains deasserted while either consumer needs it.
>=20
> Fixes: b6b2f3d5779f ("media: rcar-fcp: Handle resets")
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> ---
>  drivers/media/platform/renesas/rcar-fcp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/pl=
atform/renesas/rcar-fcp.c
> index 157d4d697571..ab5d792372ad 100644
> --- a/drivers/media/platform/renesas/rcar-fcp.c
> +++ b/drivers/media/platform/renesas/rcar-fcp.c
> @@ -172,7 +172,7 @@ static int rcar_fcp_probe(struct platform_device *pde=
v)
> =20
>  	dma_set_max_seg_size(fcp->dev, UINT_MAX);
> =20
> -	fcp->rstc =3D devm_reset_control_get_optional_exclusive(&pdev->dev, NUL=
L);
> +	fcp->rstc =3D devm_reset_control_get_optional_shared(&pdev->dev, NULL);
>  	if (IS_ERR(fcp->rstc))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(fcp->rstc),
>  				     "failed to get reset control\n");

I think this may let us run into the shared reset bug reported in [1]
(and fixed in [2] for GPIO resets only): shared resets are not properly
locked against simultaneous deassertion if the reset controller driver
doesn't set can_sleep, such that the later deassert may see the
refcount already incremented and return early, while the earlier one
still spins around in __rzv2[lh]_cpg_assert().

[1] https://lore.kernel.org/all/20261010084058.2365291-1-shengjiu.wang@oss.=
nxp.com/
[2] https://lore.kernel.org/all/20261019055301.3234571-1-shengjiu.wang@oss.=
nxp.com/

Setting can_sleep in the reset controller driver would enable mutex
locking around shared reset control refcounting and ops, but that
requires that no consumer operates on shared reset controls in atomic
context.

regards
Philipp
