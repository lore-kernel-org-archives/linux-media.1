Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651900;
	b=mzPsaEjyxgfEMhs7wf+JJwC44WhNvFLIIoV16KeqTYE/womcxJGZpCLU6Ov/CkNbWi2I
	 YgU2VzkNu8Iqg8Fmp7bMjX+bemanZQLp3wSXkn254J08F91cVACyzhHuVciN86p9395ww
	 3ya7YaEbRciTiQ3xfkUxBebxMyANPanBno+Hc0FwkTqCFmr9YN8NBzi2n7zKmf0ToEYQN
	 1OBf0X4vjuomy/jDQnEapRRpDrO9T4vp1OJJm8wm7Ybde9C0oihiPyKXOy6N4ogzixjNo
	 bJCG6qmtaZOF8Ozc5Fu8l/t18Y1YmyU07VZmwctQXZOGQmPyha+Q4X5yHK9nlk3B18g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651900;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=HCW/fgRoocW6cLfomx0ru4pcojS0lsrNs40xUPUz1Hs=;
	b=ZYtQBPkX9DIDzlZrMB6aVT18gP9t/N2X+sB7I8uF69e5fYvhOhAculqXD3PlPS/rF8qH
	 xhRjOUlPTOAolJarur0DZaR6iQ04fM+AAV80BcLwsGFGyyMMXH+ROAnKSjK0kM1BelJTQ
	 7hkhTj7dnAn1wCxmdVB77fVLVXz8UJjzFxEu2np1ygd7+HtJT//7jgxFeetDEZEYcmu61
	 ZaQnzqDyUOoJLsxvXePgoKtUm2P238MvZLE4Ct0ngTBMQLUaWdrj54edrnrtkNF4s/yp1
	 Krc8ZjaEGGApIiaqWz8rQE2vXiFpfZgpVQduA16Yd+wwIJ//NpcnYlHkWq0+yEtDKLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MWOLXQGx;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E732E606A32F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 13:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E732E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=MWOLXQGx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796651898;
	bh=HCW/fgRoocW6cLfomx0ru4pcojS0lsrNs40xUPUz1Hs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=MWOLXQGx/gdmcAc6JCA0lovGeeR7Ok0sDBaGpmNtpYAMKbKInY2R5rkA8ngGNfEVa
	 67Cxfovlk/pWjTsSkN3vJJvmCXtBWoUewAI4dLBwJ8DzbFY8XK/KL3IheYsZPYEN3r
	 b+3qOKPO6T2bX/1q2mvZI9FtbphTtJTR4ESbBRL+XGU/y8dyiP09X6Yfz3g9Ngm9GD
	 pMFvlOm99nYyYSjxe4RMtnRDWsrIhs8sS7YX1n0imRN2jbDagFLBxlZN2jh6VYkbOQ
	 +YMWWJs6Wu4kj1H1SiNiv9zSukK0R7xq5P3lXDrbUdgELn51sO+DlP/SOHtCo6PngY
	 NUTsq8RxDy5AA==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9A8A217E0048;
	Mon, 07 Dec 2026 14:58:16 +0100 (CET)
Message-ID: <12e6ef742b2095192e53340d7c3d378af196e31b.camel@collabora.com>
Subject: Re: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report
 progress of capture
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>
Cc: mchehab@kernel.org, jai.luthra@linux.dev, detlev.casanova@collabora.com,
 	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com, 
	richard.leitner@linux.dev, jackson.lee@chipsnmedia.com, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devarsht@ti.com, vigneshr@ti.com, srk@ti.com
Date: Mon, 07 Dec 2026 08:58:14 -0500
In-Reply-To: <ba9211c3-3e7f-4d24-b058-fc7a856e65d0@ti.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
	 <20261129132825.4031308-2-s-vadapalli@ti.com>
	 <a531bccd7b36304f150d3c25cfc6f4fa74f2ccd9.camel@collabora.com>
	 <265be1d1-317c-4831-b5c5-d59ffdd5630f@ti.com>
	 <e09d4f47a10f9e94b9d01b4afad5336dd57e6316.camel@collabora.com>
	 <d075c74a-a16e-4eac-8079-a9ffbfb7e613@ti.com>
	 <b9c3da26f4875cb7c06a0ba31f56b8099cf654b3.camel@collabora.com>
	 <af06ce60-e260-424f-b1b3-ead92210d2a6@ti.com>
	 <ba9211c3-3e7f-4d24-b058-fc7a856e65d0@ti.com>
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
	protocol="application/pgp-signature"; boundary="=-5IHe1PxsoiH8xh7llcJl"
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

--=-5IHe1PxsoiH8xh7llcJl
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Siddharth,

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 18:27 +0530, Siddharth Vadapalli a =
=C3=A9crit=C2=A0:
> > I will spend time thinking about this approach and its suitability to t=
he=20
> > use-case being targeted. I shall get back once I have an implementation=
 in=20
> > mind. Thank you once again for your feedback.
>=20
> Is it acceptable to have a new IOCTL that allows userspace applications t=
o=20
> query the 'progress' of a capture? The driver shall still continue=20
> servicing DMA interrupts for full-frame completions as it already does, b=
ut=20
> it shall additionally allow userspace applications to check 'how much' of=
=20
> the current buffer has been filled. With this, we no longer have a hrtime=
r=20
> overhead and leave it to the applications as to how frequently they wish =
to=20
> query and process the completed sub-frames. Please let me know your=20
> thoughts on this approach.

In your feedback, you mention the kernel uses timer. Application have
access to the same level of accuracy when using RT thread. So having the
kernel do timer, and then the application poll on a counter driven by a
timer seems inefficient when the application can just use timers directly.

Perhaps you want to extend a bit what this new design involves under the
hood?

Nicolas

--=-5IHe1PxsoiH8xh7llcJl
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxa7dgAKCRDZQZRRKWBy
9A/4AQCHGriYy0ehH8sXuvDRPrakJzP+hVkTZC2wth6Kw049twD/b8XS6iGfqjL7
/cDXH0L2td7satsrrmQI5JIkzDfdjQg=
=RFP0
-----END PGP SIGNATURE-----

--=-5IHe1PxsoiH8xh7llcJl--
