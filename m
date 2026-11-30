Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052115;
	b=nx7S9O7l6gDIGjGx+Ok2C9ioysAwyPAUl+CBqBtBfR+kCBstYBOJR2DoIHBWwzECDd9h
	 iMTZfXaLxX/vgexdnvGXYwSI8ZuQGHstEO1hUpRUYkB0IVsvmMNYa5ljdOKt2GNGp3ZyF
	 1WtlPeFoL/jwZzYb7w4GhYK+SzZ4HNn1d1o1zqREfl9+fud9mu8GgmCLlWlKkeypCaFvU
	 XEu1RAHKSqjxohAqjMf1d51xE42F9OcjWwu/VvxZ2FaLQfmL0axlpDD4//4xyL9kdDnWT
	 Yg/RfXsA4K3OPQFLe+OhTRzLxzpA2w0gYsGp2VTtIsOvDtT3TBZFcFWpQcGB3aErB0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052115;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=j8ilqqHZZdK435F0KkGs5q34LrMu9+pw3240XfQoCFw=;
	b=Yoe6VG4jn+ceunB5GEY8k6sbPOVN9rh5b2x4Wy4H1oOSJ9s5m/nYUlRf7KB+HU5xm8gW
	 ujzm4H9iDlvLjAUQKTHzqNgOyiRqBE7hbJSV8nYeKCHCmh9NXAf1Dmwjq0RK1Vg8sOICw
	 gTZEfmoXr5VNFJEtaYjaC5IurY/KKKTRO/J/ZoxELzSqRF8UhnbTD5/jKqvp/5LDiIens
	 UoL6yl7gryiof7A6ST1Dv2bsrq33O0DJx6CcHcpsheJWe+yNuWHUulZUk9jJRVM61igEt
	 RyXc1K4hNvXdbTG7ZCTJooxGhNc1tUvhBZGMFyhYr87DfC2vKXSmKAUr5SPniNHP4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jelXyTYX;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B829D606A325
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B829D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jelXyTYX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796052113;
	bh=j8ilqqHZZdK435F0KkGs5q34LrMu9+pw3240XfQoCFw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=jelXyTYXOoQcPCsGs2JTNHloYd5DCjS3dnO9bE5/PEoJpNCCD03kNWgpBvEYg4CtT
	 uCZgGXoaNjalv/cMZBkP9hhJ4SodZj/zO6Cdcig74veXSwaNgSzn1CLDUyF9SQLiQV
	 /+AIP3Pov5L1qXol+7fN3Zq2rrj23qGe+7e6fSBFM0N6l2VGs2qoM6Y4t5krgfECdt
	 QD4EfyGGUgc87YihH5BH0H25rLn3CP0mn6iVvKn3x1Zw0idNySg2rN+jMk/VbXPcM/
	 cxs1fHHJUkLkZuveLRPK2wcki3u0uBl22Q55pREjCUJU+VMXjm8yucSLaD9MBfDDki
	 ojAAjyGISD9Dg==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4247B17E03F1;
	Mon, 30 Nov 2026 16:21:51 +0100 (CET)
Message-ID: <a531bccd7b36304f150d3c25cfc6f4fa74f2ccd9.camel@collabora.com>
Subject: Re: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report
 progress of capture
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>, mchehab@kernel.org, 
	jai.luthra@linux.dev, detlev.casanova@collabora.com,
 hverkuil+cisco@kernel.org, 	sakari.ailus@linux.intel.com,
 richard.leitner@linux.dev, 	jackson.lee@chipsnmedia.com
Cc: linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devarsht@ti.com, vigneshr@ti.com, srk@ti.com
Date: Mon, 30 Nov 2026 10:21:49 -0500
In-Reply-To: <20261129132825.4031308-2-s-vadapalli@ti.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
	 <20261129132825.4031308-2-s-vadapalli@ti.com>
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
	protocol="application/pgp-signature"; boundary="=-U+z3gm4UHpVTI43ndFsw"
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

--=-U+z3gm4UHpVTI43ndFsw
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le dimanche 29 novembre 2026 =C3=A0 18:58 +0530, Siddharth Vadapalli a =C3=
=A9crit=C2=A0:
> +=09The buffer remains owned by the driver until it is dequeued, and the
> +=09driver does not perform any cache maintenance on the part of the
> +=09buffer that was reported. An application that reads that part before
> +=09the buffer is dequeued must make sure that its mapping is coherent
> +=09with DMA, which is not the case for memory allocated with
> +=09``V4L2_MEMORY_FLAG_NON_COHERENT``. For buffers with memory type
> +=09``V4L2_MEMORY_DMABUF``, cache management is the responsibility of
> +=09the exporter of the buffer.


I think outside of write-combine, which you likely use, this is completely
unusable. Its not possible to do device cache management properly without t=
he
context the driver has.

May I propose for the event to deliver a dma fence. Then the driver that do=
 use
device caches can spawn a worker that will signal the fence when the memory=
 is
actually ready. On top of which, you can deliver the fence once the transfe=
r is
proven to have started, rather then when its complet. Sub-frame, unless you=
 only
care about really slow devices, introduce very tight timing which only dma
fences will really cover.

Nicolas

--=-U+z3gm4UHpVTI43ndFsw
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaw2UjQAKCRDZQZRRKWBy
9Az9AQDk54YFLr/1YyXBwLvbhPM5CbD454m//BIaIHetuSQqYAEA7p6mB7wdjnTK
WTTPH4gJKLjXaE5D3qWK3abfqJxlRQg=
=mfSG
-----END PGP SIGNATURE-----

--=-U+z3gm4UHpVTI43ndFsw--
