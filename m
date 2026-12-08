Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741634;
	b=UoLxSDFpzi1OivGIA51zLq+hgksx1nWgufe+r4gtxF2aJ4ghwsOkmkIoAGPkwk6xZfwE
	 SvKPUUATYmu+HVaaHW76ke4dfmBbjFhHVpndH1ZuumWsReCzcOcmHaejiuG0zYYezD+Co
	 RnPNGq6D6kLrwcQvelz5npiCn8z+cfBF3zUF+oKp03PFEn57UnFQTTd35xT4yJyIkz0Yi
	 rFTF3NGAGzTWugALjkNCL2aWtd/DQvBjvudJB3mJLGdJtuLDYXlGcP9JsLfL5pwj73Mq5
	 UkCE9JKcavJiGCr9ECtCE3d3jL11uHp9z+VbqT2W8gR0DVLQMgjP5/6coKPgzur1ulQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741634;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=JdiO3X8PX5RkOHW7EVK89YsK9JZLVRQEQhgE5HQ4ZNo=;
	b=Yu6iKfG7fTb4TbHaLTpbIqvseOq64/RG5x3XamNaJwmBZQtt5A/9aNqiqKJHLYA/A8XQ
	 pf4Z3JYe41spA92RFjbSs3wffM9TnJF8gUqPzCHMjJR/p27Y18wXgrp5Wpv4X54jPwnrN
	 QzmbQhWUpFeKLfg9YLXOKxamCkb7g7l/NB4D4yXA7YwXid6zL9PCHC/Kt/+gG5pShBITq
	 a46oJ5o/5Qgycv6kp25xR7bFNeRx0CUTpMYBW+87D/EvuFFNh3jYQF5HfVf/Ss0mIX+bG
	 lRgU304xawKMAaZMFKGJbEURUqM7Clc/G4j8yY31wd/pijn8xfTPNLNiquLH4AKV0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eduTJTMU;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E807606A68E
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 14:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E807606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eduTJTMU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796741632;
	bh=0Im9zABP7CYf7Pdq/24BmWfZaR+UJJCjFuMrBXyfzEI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=eduTJTMUrvAogaCPliUHM4h/2hUGUR5bbxi6Y23yHu5N0O9xnMJ3igfXiNoT+Z9/M
	 YGMJvavLUG6JyiOz+cSy122Vh2C5qs7yZO3j89klPEREErwzRx/l2WAz4xq6kko7S5
	 7VbDglQwa1yOFpt3+gDad/RjUykrHpxI75bgpgH+2OtI6LiHbRl+mTLYxkj8sjVeOW
	 ey72JXqNHDyk5cDCR0dYJXw75hmoW3yWT24sIOct9GBQAaxR6/6De+SUMHI6nmzTTy
	 p2CoFWGI28zgqXblzef+J7KZ89n4x1qASXEaeAFiKUX+Zvov575NZpYBFjZYWy/amx
	 t7y0j/GYJ5SOg==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 49DB917E0CF4;
	Tue, 08 Dec 2026 15:53:51 +0100 (CET)
Message-ID: <0707c758f6f8850f6e3ede79e08b8740328334b6.camel@collabora.com>
Subject: Re: [PATCH 0/3] media: chips-media: wave5: Check three values from
 the firmware
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: maoyixie.tju@gmail.com, Nas Chung <nas.chung@chipsnmedia.com>, Jackson
 Lee	 <jackson.lee@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Date: Tue, 08 Dec 2026 09:53:49 -0500
In-Reply-To: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
References: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-Ze0OXHQLESlmZgh+aurX"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-Ze0OXHQLESlmZgh+aurX
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le mardi 08 d=C3=A9cembre 2026 =C3=A0 20:43 +0800, Maoyi Xie via B4 Relay a=
 =C3=A9crit=C2=A0:
> The wave5 encoder uses the frame buffer count and the source index from
> the firmware without a range check. The decoder checks its frame buffer
> count only after wave5_prepare_fb() has filled the arrays. The patches
> are independent.
>=20
> Patches 1 and 2 fix bugs found with a CodeQL-based static analysis tool
> that we are developing. I noticed the decoder bug during an LLM-assisted
> review of them. Sashiko had reported it in June. Each case was
> reproduced in a userspace harness under AddressSanitizer. Not tested on
> hardware. Compile-tested with W=3D1 on next-20261116.
>=20
> I used an LLM to help write the harnesses and these patches.

What was your objective with these patch? Did you define the firmware as
untrusted? We usually assume firmware are trusted to avoid over
complicating everything, and fortify the evident spot and places where
testing showed that some version of the firmware miss-behave.

How much testing of your changes have you done?

cheers,
Nicolas

>=20
> ---
> Maoyi Xie (3):
>       media: chips-media: wave5: Check the encoder frame buffer count
>       media: chips-media: wave5: Check the encoder source index
>       media: chips-media: wave5: Check the decoder frame buffer count
>=20
>  drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 3 +++
>  drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 6 ++++++
>  drivers/media/platform/chips-media/wave5/wave5-vpuapi.c  | 5 ++++-
>  3 files changed, 13 insertions(+), 1 deletion(-)
> ---
> base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
> change-id: 20261208-wave5-fw-values-de65459e4fc4
>=20
> Best regards,

--=-Ze0OXHQLESlmZgh+aurX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxgZ/QAKCRDZQZRRKWBy
9CDfAP9PKFZVZN/SlBCKJe8f6i+kAMhVdTBWmzR67nV6qZFnxAEArkHbqN3H4Qq5
bOpVjsX/LPxJsvEylpLANYErHs16xgo=
=VtC4
-----END PGP SIGNATURE-----

--=-Ze0OXHQLESlmZgh+aurX--
