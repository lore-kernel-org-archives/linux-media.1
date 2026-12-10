Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884177;
	b=RpS22XRP7tVGSkwK0jnCK+sq5ZBUfNTmJDZovRlre8UPCTwuSVxj6tWIKnP+7HIixlvw
	 NnDJ/fXiOVWFNWXyzihnUF+FKsc3q+ULSgfUs5X6kiHzZMIH0pI4S3OL50CGrAdvZ7J0F
	 GWPypHdn3trB41r9IRno8+ceeHHA1xpoiAwarqxjdvCE2oihN9HdaMm5jV/qluT53rU/I
	 a8hjEgooXQUVRS6CwvTOAcAgl4e5Ee50/Ai8t67X0xexhce+4eNGuTMzjLkV0eu1SiHJS
	 7nFL3hTp9BCPfLndifCbNY/ViNR2eTtNfppka0It/9Tjufx3vyvN2hwKqrXQPs9K6Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884177;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=vpfW4p1CGGPMHEilItOdV252TurmPiEXGzqAf5ObnOM=;
	b=RsTcm4G/tqSA+gheLTtcUhXvPzjfZJom55y0sJhKMdjD/8cS/pd0E3sAw7CxP+6vNnKP
	 ve+/Icr4ek3nTgvOoLCRjgfxQIvaFbH65xm6B+Y9Ghsi9V8K8cdjP7OO2cphlg/c9NK0y
	 ubLupE6kcKzSwjW278voqWeh57K7eN/hfP4qWvQzluYU5ifEIRWPVmC0GxhFyMwuA+aA4
	 wfl3P2RAklMokSILRdxPM2YIG9u77pyIQBObenK8Tc7dApXEn4kxQUmKqk/gEtGEkmVFU
	 iFqL687inqBYf2LZf7MeeZ9cCl3FKfjmPwTtUea/tm6qYZ23wrE/45e372ykH2X355g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dl8y6v3B;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 115EB606A31D;
	Thu, 10 Dec 2026 06:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dl8y6v3B
Received: from neptunite.rasen.tech (unknown [IPv6:2400:2411:160:2f00:902a:eba7:d72b:ff8c])
	by perceval.ideasonboard.com (Postfix) with UTF8SMTPSA id 5B448270;
	Thu, 10 Dec 2026 07:26:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796884009;
	bh=kT5/ne1Oa0QTFQujWFIpfy5vHUNewu0nZMoQopfkK2k=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=dl8y6v3Bu1EdKjaycyIEcogpa8am+QDuG0te9+6LET/F8PG7g736n++LIJ56EQaOW
	 0sfuveYdX/e35Ln65BQhZs9cAOEbPIkqsEWdsknDfJ7WUR/FM8K1ogG0wDKrYBJNdh
	 cqwWyKhMEa6CKUpeVK/N8LH2pMckYdGvOfaih/9o=
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH] media: rcar-fcp: Request the shared reset control
From: Paul Elder <paul.elder@ideasonboard.com>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, Fabrizio Castro <fabrizio.castro.jz@renesas.com>, Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, Hans Verkuil <hverkuil+cisco@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Magnus Damm <magnus.damm@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Paul Elder <paul.elder+renesas@ideasonboard.com>, Philipp Zabel <p.zabel@pengutronix.de>, Prabhakar <prabhakar.csengg@gmail.com>
Date: Thu, 10 Dec 2026 15:29:28 +0900
Message-ID: <179688416806.1095791.1633651439794323971@neptunite.rasen.tech>
User-Agent: alot/0.0.0

Quoting Prabhakar (2026-12-07 00:12:10)
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>=20
> Several RZ SoCs have an FCP and VSP that share a reset line. FCP
> requests it exclusively, while VSP requests it shared. On RZ/V2N,
> this causes VSP probe to fail with -EBUSY:
>=20
>   vsp1 16480000.vsp: error -EBUSY: failed to get reset control

Oops, my bad.

>=20
> Request the FCP reset as shared so both drivers can acquire it and
> the reset remains deasserted while either consumer needs it.
>=20
> Fixes: b6b2f3d5779f ("media: rcar-fcp: Handle resets")
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>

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
>         dma_set_max_seg_size(fcp->dev, UINT_MAX);
> =20
> -       fcp->rstc =3D devm_reset_control_get_optional_exclusive(&pdev->de=
v, NULL);
> +       fcp->rstc =3D devm_reset_control_get_optional_shared(&pdev->dev, =
NULL);
>         if (IS_ERR(fcp->rstc))
>                 return dev_err_probe(&pdev->dev, PTR_ERR(fcp->rstc),
>                                      "failed to get reset control\n");
> --=20
> 2.56.1
>
