Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883242;
	b=CvP7G+4tzZDp8+aR/7nJO/HVbTM3kLr4NduntWBnPgjGvvpbE5ZzAgcxmWvomM89fu6S
	 ug5CH1/3uYTCJYWC2nYqYOUdzPy7U+3PqNDnV1HQLm0QEyahkWnd+aqSY3kgF6P9A5mlB
	 7U8vA69kRBZJHE/SytSgMZgsVpuTeH1GUTKH/WpAPW1udna3d8lA1jmgH00Smst1HsshK
	 BvCpvqyOdBSFxSf6Bbj21NEno5rSwK2MJfWXZrADLT80ReLxu11HHzo5EhAv2IdCfvLis
	 14YlteeZV1AXhKDBreJBrIyFS/jcplaYdw9knsWSvA4LdWNcn7ufI3bkoLBUC4CDMng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883242;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JIA2RAbg8rpvqdDDlnDzDX7NbHweQ+3jXaIBmiCKkeE=;
	b=clRyaVvDNset7aZIMo00q+ttMnFtLmTbzn7uMyHpbXESX+w5Lh0DATrnGQNf6Fm2XKpv
	 LBSJT9UqC+4h4jDOe2c+3MIfsRmjRB5CxgnYyWc8flj9aZu8OsEluDVPa1NLglAtbz+W9
	 WrKFwxemTmYuUM5qqF5ITCzYlf3AfvdF+/BhBMaVVqffVMpMnMQKh5vdiXTqbyfRA84lF
	 LvFovEJMQ7H88K8gSJ4pW/75vTvP8w0OlhiA2voTsdqyISZD2lAG5K/SFuuZQbT5bFQsn
	 /0OtIUnyBZeMwyjx/YBxqImTPdJI3USwMzlQNb4Qe6hvV/S5kRtQvOfR1hs0FtC1FVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPDPIunS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A5C606A330;
	Mon, 21 Dec 2026 20:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPDPIunS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C041F000D9;
	Mon, 21 Dec 2026 20:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883241;
	bh=JIA2RAbg8rpvqdDDlnDzDX7NbHweQ+3jXaIBmiCKkeE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UPDPIunSNqnZWFQg8mSVowJL6rX1Owkox4ntDJ1pO7sThp6RZAjEFNX7UoBAkC7y9
	 B8Zik4vArYWpVuBZ8Scr/FS0/NuckBNwQc/Dskzbd58EJnT27eQ1W1llzvCYL8vaxg
	 tnTPZFpb5dsWGPaJqte96tZlGsHl5k3wDyVOsfno+dzLVWI5tI72+BCkyvg9jcP7Vo
	 85Rm1GtrRRewuqQsLQGtvuZm8Tv7LdBHGReoMqy4MPEdXOwOHGqgMYONS1sr6LtLJ6
	 NPXkZFTvTpbLwA5zE7OWO6fahU140yJrIPA6IKuicHNTEqT7HoCGkjho7KllLPgqaw
	 5ZPaWT5MoiSdA==
Date: Mon, 21 Dec 2026 20:00:37 +0000
From: Conor Dooley <conor@kernel.org>
To: emcp@enser.io
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-media@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] media: dt-bindings: dongwoon,dw9807-vcm: Add DW9808
 and supplies
Message-ID: <20261221-heavily-these-7de89b53e4b8@spud>
References: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
 <20261221-b4-dw9808-v1-1-515c0f1545ce@enser.io>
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
	protocol="application/pgp-signature"; boundary="0/iVoOwmrVSOnFph"
Content-Disposition: inline
In-Reply-To: <20261221-b4-dw9808-v1-1-515c0f1545ce@enser.io>

--0/iVoOwmrVSOnFph
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 07:48:45AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The DW9808 is a lens driver with the DW9807 register interface plus a
> ring (SAC) drive mode. The driver has to know which part it is talking
> to, so give it its own compatible rather than a fallback.
>=20
> Also document the optional core and I/O supplies. On the Samsung Galaxy
> Tab S6 they are switched, and they are off whenever the camera sensor
> they are shared with is powered down.

Are they actually optional? Doubt the part works without supplies?

> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Bin this. The signoff conveys this info.

pw-bot: changes-requested

>=20
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
>  .../bindings/media/i2c/dongwoon,dw9807-vcm.yaml    | 22 ++++++++++++++++=
+++---
>  1 file changed, 19 insertions(+), 3 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-=
vcm.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.=
yaml
> index aae246ca3fcf..44665a70fa81 100644
> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
> @@ -5,22 +5,31 @@
>  $id: http://devicetree.org/schemas/media/i2c/dongwoon,dw9807-vcm.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: Dongwoon Anatech DW9807 voice coil lens driver
> +title: Dongwoon Anatech DW9807 and DW9808 voice coil lens drivers
> =20
>  maintainers:
>    - Sakari Ailus <sakari.ailus@linux.intel.com>
> =20
>  description: |
>    DW9807 is a 10-bit DAC with current sink capability. It is intended for
> -  controlling voice coil lenses.
> +  controlling voice coil lenses. DW9808 has the same register interface =
and
> +  adds a ring (SAC) drive mode.
> =20
>  properties:
>    compatible:
> -    const: dongwoon,dw9807-vcm
> +    enum:
> +      - dongwoon,dw9807-vcm
> +      - dongwoon,dw9808
> =20
>    reg:
>      maxItems: 1
> =20
> +  vdd-supply:
> +    description: Core supply.
> +
> +  vio-supply:
> +    description: I2C I/O supply.
> +
>  required:
>    - compatible
>    - reg
> @@ -37,5 +46,12 @@ examples:
>              compatible =3D "dongwoon,dw9807-vcm";
>              reg =3D <0x0e>;
>          };
> +
> +        lens@c {
> +            compatible =3D "dongwoon,dw9808";
> +            reg =3D <0x0c>;
> +            vdd-supply =3D <&vreg_cam_vana>;
> +            vio-supply =3D <&vreg_cam_vio>;
> +        };
>      };
>  ...
>=20
> --=20
> 2.56.1
>=20
>=20

--0/iVoOwmrVSOnFph
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymFZQAKCRB4tDGHoIJi
0m15AP9ATCsLqtkGoa+fSorEW7BnRP3A/C2eDo4vAyQy7BOsFAEA5lyRC/LjAJXV
3aMFveCZqKG22/Lk45EVPLEtTFlyMgk=
=sgeH
-----END PGP SIGNATURE-----

--0/iVoOwmrVSOnFph--
