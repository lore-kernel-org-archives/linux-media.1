Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626221;
	b=2uzt5AiVITY9l7PXYXezh0no0jsbaa63rbxiZ9g6AkohSXeou4RNamAs36x4HDk5Saf8
	 qltpkUdJkBgLVXU8ladJd0KrrTycY78xGWn7CV9DqbrSzzWcTpGMue40TALSRod+V09kw
	 +J3AIpAsoqAKTorEVHVPbJCLMu7pTQ1fSorTNNjoNdv79FMbwDx9PtZ+YE9zbsEEvEAar
	 tDykBe7r6qbKNLBvsXciuSBV+gRyZVCre2vwPWQul13Lpr7BkU1wrtfVOzjs2woLBDE4Z
	 xEhr4KhJK3knHooihAETbpxxd6kqzu2aG3XfzNghkWqVQ4BpDcKCXXubv6YPJ1J4F/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626221;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=aH3IOaz7kvrEIG34EY64qzTgkrg8JAMOvN3eYycWI/4=;
	b=pXy9dpyG4XlrF+3UipPv9IDQCz3aVY34Qm6z2sBsznnDF0OAgM722jy/ZEutJ44dQ8ui
	 PvPOCYSXznnzYaFenC0KKZluT9ysIP3/zkWvs9PcYQ1+27/PxmZj01hZZlMM3YNLomTAD
	 Y2aLEXHXWIuOHQOA9s0eaPi5j9XOBwFmAFOZ02WjUff1ea9OOw4KjDS/JwxtY0un+wLFR
	 7J11olafWz/kmxrRCtu89/EnD/H+JjU4kD3cwmtgzoiqU06MRdwVmoj+gqugVghuItoYI
	 2hvomyuvBkPs1j61GvSemE2R+mHBLmjA3/LcsJ+bEfNqfvHXOXQZGnSsvBN3Vq2Gb8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwBkPnO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2116A606A698;
	Wed, 30 Dec 2026 10:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwBkPnO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885461F008B3;
	Wed, 30 Dec 2026 10:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626220;
	bh=aH3IOaz7kvrEIG34EY64qzTgkrg8JAMOvN3eYycWI/4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AwBkPnO8mPnDer5DXmBdVi+Sg54i4sGmdZy/qTMaTImdtpM6JXg6BRJDwJ7xkkiYx
	 W5K5Nd94vZfw8x8+vP1gBk4aN7sJWh3ytCAiZG7MVrs36nGs9lqeBSXsVdsdJnKIb2
	 pGeYAX3n9BmIlQPmEddNgr631vCvE39I4NPHiY+ObQiYkAPaZ2t58Z1SKoMr4BdRQt
	 pa3ik0D7Ozll8Cnd9oD7hagci5X1g42iqjLdE8DKSbcVkr0wMQuPKHNV8Y2jeeNZYl
	 d8FuWbuD5yP9kgGLE1mzeP8Z+kUaEaOzL9krtwM4Mtn95zvs3ZWBV05y6jVsof2eHY
	 5rYOdg59Le0sQ==
Date: Wed, 30 Dec 2026 11:23:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mathesh Velayudan <123v.mathesh@gmail.com>
Cc: mchehab@kernel.org, sakari.ailus@linux.intel.com, 
	dan.scally@ideasonboard.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	git@apitzsch.eu, linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Message-ID: <20261230-healthy-pheasant-of-snow-4fdca2@quoll>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>

On Tue, Dec 29, 2026 at 07:55:25PM +0530, Mathesh Velayudan wrote:
> Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
> which is register-compatible with the DW9800K and differs in its default
> VCM switching frequency.
>=20
> Constrain dongwoon,sac-mode to values 0..3 with default 1 for both
> dongwoon,dw9800k and dongwoon,dw9800w, matching the 2-bit SAC field at
> bit 6 of the MODE register.
>=20
> Also avoid breaking digital-to-analog across lines in the description.
>=20
> Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>

Please use b4 to send patches, so you will have correct cover letter
with changelog and correct patch threading.

Otherwise please point me to the changelog.

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/sub=
mitting-patches.rst#L830




> ---
>  .../bindings/media/i2c/dongwoon,dw9719.yaml   | 28 ++++++++++++++++---
>  1 file changed, 24 insertions(+), 4 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.=
yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> index 8e8d62436e0d..0b1f51e5603b 100644
> --- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> +++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
> @@ -10,10 +10,12 @@ maintainers:
>    - Andr=C3=A9 Apitzsch <git@apitzsch.eu>
> =20
>  description:
> -  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog co=
nverter
> -  with 100 mA output current sink capability, designed for linear contro=
l of
> -  voice coil motors (VCM) in camera lenses. This chip provides a Smart A=
ctuator
> -  Control (SAC) mode intended for driving voice coil lenses in camera mo=
dules.
> +  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit
> +  digital-to-analog converter with output current sink capability, desig=
ned for
> +  linear control of voice coil motors (VCM) in camera lenses. These chips
> +  provide a Smart Actuator Control (SAC) mode intended for driving voice=
 coil
> +  lenses in camera modules. The DW9800W is register-compatible with the =
DW9800K
> +  and differs in its default VCM switching frequency.
> =20
>  properties:
>    compatible:
> @@ -22,6 +24,7 @@ properties:
>        - dongwoon,dw9719
>        - dongwoon,dw9761
>        - dongwoon,dw9800k
> +      - dongwoon,dw9800w
> =20
>    reg:
>      maxItems: 1
> @@ -69,6 +72,23 @@ allOf:
>            maximum: 15
>            default: 0
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - dongwoon,dw9800k
> +              - dongwoon,dw9800w
> +    then:
> +      properties:
> +        dongwoon,sac-mode:
> +          enum:
> +            - 0   # Direct mode
> +            - 1   # LSC mode
> +            - 2   # SAC1 mode
> +            - 3   # SAC2 mode
> +          default: 1

You should move the 'default' from top level to "else:" branch.

And change for dw9800k should be in different commit with its own
explanation.

Best regards,
Krzysztof

