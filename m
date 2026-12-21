Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881913;
	b=cb+to4o9VJAKchUvjvOhO11eD7phoiLSandcV1fM5t/KJg4H7iYCHiv3gFDURYfJq55f
	 Q3A+2kRu5OmScV8/w4/ANcsacFj8WXcI81ysmCEZjYrl0lxX0n0B3T6x2ZwKzWwI25sft
	 CLZ5EFgUwFmNW4rHTkmrMYX9msiAv7UzRwGEk/uNpUXjMdll9Fve5bAJgCahGzj8eYzkg
	 IyHWVUF6pwfLsGQEiwR5kTFm9QuDLB3CWNEmd+PzvS+Cksb6k013W09LrdXCR7UI1tcDk
	 8yrc/3frOC6711N5H6r/jUQ5LRXdfSmy9il2RnGrE/7sB02fskPmEzLQICnaHBOGBIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ccJF4+015IyubYoPOTEiV+U1ygqpbVSQnyqSFkxfJFY=;
	b=MpCho9OM7Ub5xOAdYo2SfakLznUv0soY+nwaDRMF1IBVZxxhMbSeWZ/buXdJSjF2W/IK
	 X7+ATOhwKEgIIpLLu57TBV48QoqT+vJMi+rcoNv9grxsWHJ2S+BWpCZDV9eieJ3p06V9b
	 nuyWZeYAn4YkkxgQznzfwG7CEHtrjA8FnbgpqM6MaJCwbE1NJVQVgGPl/PEVE/oqTt1Qa
	 bpOKkP8zAXLSC1DILF70itkj3ZyaJWE/Nt5LHs1qz/XLPXS2d/JE5MX7teGFfD1QKjodT
	 kle5UbLC6DsjMLm4Ggry8GuDoanAvMfBfG2d3dXWD4tYGF2Yx7mrRjIGamqL/x0nfHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+cFWyLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420D8606A333;
	Mon, 21 Dec 2026 19:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+cFWyLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB261F000D9;
	Mon, 21 Dec 2026 19:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881912;
	bh=ccJF4+015IyubYoPOTEiV+U1ygqpbVSQnyqSFkxfJFY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C+cFWyLRuNsW6et2z2gPZoC1GjsBJ5FW4qLPHFR915UVVKdnmfY2MTv3ImU6yuqKa
	 +5poku3LlG92x3PBFMw95OCGF/vivwfToYi0ItFqzA3LbETT7Qs+LwS2kUgqvsn+nG
	 cZYA6tDkpJH/c54zAN/LkdRlYFLF+5W0fHMLIDYeRlb2TZ463/el2aU4HjQCi2M2H9
	 PyRu9V3GbUwJdEkDNlhKbkAlCueFFkBsy9M099MLBkBaJB9GFyfrK/AvjYIpPOmrFx
	 gvvPtj1I1/42h9yzAhqFfylYNwlN4cw5UDq9PuEozazZOJKQIU5zpdoBaHY54ZCAeq
	 U42IT5jAql29w==
Date: Mon, 21 Dec 2026 19:38:28 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: media: amlogic,meson6-ir: Add Amlogic SC2
Message-ID: <20261221-spiral-comment-57180b2623ae@spud>
References: <20261221-sc2-ir-v1-1-218f266fdbb3@gmail.com>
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
	protocol="application/pgp-signature"; boundary="cOm+IE3XwjE9wXtX"
Content-Disposition: inline
In-Reply-To: <20261221-sc2-ir-v1-1-218f266fdbb3@gmail.com>

--cOm+IE3XwjE9wXtX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:01:09PM +0000, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
>=20
> Amlogic's SC2 (S905X4) and S4 device trees use the same IR receiver
> binding, register ranges and NEC decoder configuration. Document
> amlogic,sc2-ir with amlogic,meson-s4-ir as the fallback to select the
> existing hardware decoder support.
>=20
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-s=
c2.dtsi#1440
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-s=
4.dtsi#1774

What is the point of these links? The only sort of links you could in
theory have for a patch like this with any value are documentation of
the device, not some downstream kernel repo.
Drop if respinning,
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Thanks,
Conor.

> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
> same peripheral register map for most blocks. Mainline has no SC2
> support yet; this is part of a set of small series adding it, ending
> with the SC2 SoC and Jio JMSC200A board device trees.
>=20
> Testing: Built on next-20261217 with the combined SC2 series.
> The revised device tree has not yet been booted on the board.
> The IR receiver is disabled on the Jio JMSC200A. IR reception
> and hardware decoding were not tested.
>=20
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.
> ---
>  Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.ya=
ml b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> index 27c89f8f8c3d..ffc41b594427 100644
> --- a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> +++ b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> @@ -20,6 +20,9 @@ properties:
>            - amlogic,meson8b-ir
>            - amlogic,meson-gxbb-ir
>            - amlogic,meson-s4-ir
> +      - items:
> +          - const: amlogic,sc2-ir
> +          - const: amlogic,meson-s4-ir
>        - items:
>            - const: amlogic,meson-gx-ir
>            - const: amlogic,meson-gxbb-ir
>=20
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261221-sc2-ir-8926c7a39655
>=20
> Best regards,
> -- =20
> Mayank Raut <msingh2127@gmail.com>
>=20
>=20

--cOm+IE3XwjE9wXtX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymANAAKCRB4tDGHoIJi
0ppVAQD6rd3ymOtKwcG0OZfdX2h9HsfWCgiQV2Q0z634Im+jPAEAwMzV599PyP7B
qLSW4HcrZ3WGfQMCAzf1q/fuw2nlUg4=
=eExp
-----END PGP SIGNATURE-----

--cOm+IE3XwjE9wXtX--
