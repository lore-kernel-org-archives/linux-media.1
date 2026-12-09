Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841067;
	b=oHYQ8mnwDwBWQxLtgLGArcASkBTjfbmXcv76I7xtTVbqKyOqTv60mztcTaFrO8pIHUP2
	 0Q6FnozsRJtGA9nHP73gNxcUCS3P1prv6S1KcJkahRLVmWlHAI6vRwjAp+CY8RiuaiAiu
	 7aaok36UvFBg54ZP+g15+mDJU3i7hmIQYra8JxZgwGndcGzUGiDLQYNurErQaUXmSas0O
	 9x+Y2nLml83S2pN53KXaaRQ2r3N6HTzsEZOOJkU5WNiZmf/3EUhFSBvUJJsMXWHi5qZ0G
	 XhjvTxOHYhKQEyDPQUMEEZVM3P8W/EjON5EBGbuMJM18HVexadiGF1Im1SgnfZqMPRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841067;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YbS3eckGw2ckUeu5YsB2ozNdKBALPTKVrTjKWBCezV8=;
	b=hsCslTj1UBnWcwFgpsxkaRijK2M7v5cLj1jp75eeOBV6BvdPUewUl8anRa7XpWFEMsi8
	 OwRha/u74x3TT8sbG4kc9wsMYG5XiOhaQ/0n5C7ylKizSoRWemqqi/yjBgG3DX1Y4oh46
	 aPvraTHhq1qq/NltS/foQzUZRy6Z/M/T5tuIW4uTtLUPavtSPB+YI+b4KZsGa/PuY94dn
	 e7NQ2EIGyr0kLhldxS3eyXBapT27we6E2Gv5lpW3SJt1vm7qoct1+iJVN9iU9Rj5GCOQY
	 FdatRskKKiUl/hTWQ50RgQ/vdYH793peuCI2gpLfdJCa0m8AN26xMOHfrz6AlfNJEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2sn1miA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615AA606A31A;
	Wed,  9 Dec 2026 18:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2sn1miA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08891F0092B;
	Wed,  9 Dec 2026 18:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841067;
	bh=YbS3eckGw2ckUeu5YsB2ozNdKBALPTKVrTjKWBCezV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G2sn1miAfYMe6K2WDsrL3VRNd30Q2aEmspRh1Fn/V/J3PLmPkxL91fE04Ed8LNctT
	 aex7bZoYyTR0lb922B5yjj7tnb1KT6NV5r7dDYIGmqn2qurRIYAQre/Dzb2x6ELUdR
	 RdKnrj9bKwhZHPE0fdxiG8uKQu6l10ENIlenexOzJIq3mRkdXI/hX8uxJk3SkncvCu
	 lkD3Fv2nE9XH7fn5q2np2+0K4C9LW5Y23HQWubJYGBVySrmRer+k5A4JieO/rbKahI
	 74ZYe2MAb4XRHidtKA1GFS6Fu7winVsl5lsvfAeADWNKBC2agZkV6jo7IUwN58Uaaa
	 PHUAPv6FnWR9g==
Date: Wed, 9 Dec 2026 18:31:02 +0000
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] media: dt-bindings: renesas,rzg2l-cru: Document
 RZ/V2H
Message-ID: <20261209-little-clamp-aaa983a923f6@spud>
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
 <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="d6+p26X0DTAaG92f"
Content-Disposition: inline
In-Reply-To: <20261209-b4-mali-c55-renesas-cru-v1-1-af710f42ded2@kernel.org>

--d6+p26X0DTAaG92f
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 01:07:29AM +0100, Linus Walleij wrote:
> The RZ/V2H(P) CRU uses the RZ/G3E register layout and resource
> interface. Describe it with a SoC-specific compatible followed by the
> RZ/G3E fallback.
>=20
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
>  Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.ya=
ml b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> index 47e18690fa57..e2768609eb9b 100644
> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
> @@ -25,6 +25,9 @@ properties:
>                - renesas,r9a07g054-cru       # RZ/V2L
>            - const: renesas,rzg2l-cru
>        - const: renesas,r9a09g047-cru        # RZ/G3E
> +      - items:
> +          - const: renesas,r9a09g057-cru    # RZ/V2H(P)
> +          - const: renesas,r9a09g047-cru

Sounds like this is not valid, so
pw-bot: changes-requested

Thanks,
Conor.

> =20
>    reg:
>      maxItems: 1
>=20
> --=20
> 2.56.1
>=20

--d6+p26X0DTAaG92f
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmeZgAKCRB4tDGHoIJi
0kANAQDOggzahx2Pq+M6w/+aw3HaFeOybkvCLGj4x76wfsG8sAD/ZO6i8G6SbT4T
QmDkvfGZF5xgzrBNpxtAl9X7UZA7pQ8=
=GWwv
-----END PGP SIGNATURE-----

--d6+p26X0DTAaG92f--
