Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153368;
	b=ZHOrgvCfMPLYP8BmTqbufBXh9+YEc4H7PC0P2YiRxH5ZnMF0WY6vwOQuVqanzLAknZO5
	 9/vfMbrJejMCzlLxIJaLnNJb3UYTZM4Bdi9DBkPiqqDcxiveUC+EL/La1vHaEQ3tnUHzm
	 xiXvFA186KrdBp/b6kfcIpvBuet8bHYcPsPVJkKw79ZKDNhvLFbzv/6GccHcwPeVqlXCr
	 xEfjoJ9jsSOKYIDn9y4vkcozrtwPtWnF+OjoxnS00JYPHNFOowPDhUYGU8WcRcQV5yIc1
	 Dkkvcbuxk4zyeUiyEJX4BC+HLF/kkYxLUHdGGsNyMMp2ghT0qTZSeTsWIeGDl63dviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153368;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=6GRx1Qgt5RNN24LrAxu/X91zNw7PTD3VJ2Z9OZK1vME=;
	b=ljmX4crWhG0cz5oAiCdbFaGESmkF5Oky3MXtZ35U1ZODpV6+4SgvVaPWSUMs+L2DVoGN
	 zlGyWYBHxN7yqBEZ3M+chitacpjzRbvI9dxbMN5Z4I7QEEkBkHmS4ZhHHsGksZHUE3Ucl
	 /C6M0bE/MC7XcTUlX1VXUVvgRMVHNqRTyymUyeBppojS/H14nPnSzl603mNomgN902RGj
	 6NA7AnAzLANckB3LCqBWuSH45PifJhUREj5Q4F+p5o0NKCeTDUnoCzmbg/IQv4OQ7HrVe
	 46Mk4npzujKFMEWJlELDi5RP/+zuhPR0+NquFF1X9o1YdVDyywIBQmEv31Q4w0tdwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JfAZ0b03;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B06606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 19:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JfAZ0b03
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796153365;
	bh=6GRx1Qgt5RNN24LrAxu/X91zNw7PTD3VJ2Z9OZK1vME=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=JfAZ0b03J+82P8PpwXpQQ1xevxgJIEYox0gJmAmEeqXxK2mm+WmAR/hW/uZTxSWIo
	 iwbPT6GO+azFa2UDthKk0nFMWvg5y2PykgrCxWCp17Tid9o0r5GFuBSWGgX3+ePbWS
	 pZYHa8RZs+BjQbi5tOuBG677NFDW2MOya3dbDh0CoJSAbNiTSjrMR7Yp7v0zejGG/n
	 ReUqvin3XVOMu7G6rWO7w5BL7XY4iK5CXlAHPTUUdG2dBQpq6JBu8a4AaSQOgjZPQG
	 zaipN9e0SugEKAqUd/7h5exZe0G896TausGIOcvgORsNsk20BQNbjBC6VY8dhEObgM
	 j/FRxDMk5OR1w==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4F6CC17E0883;
	Tue, 01 Dec 2026 20:29:24 +0100 (CET)
Message-ID: <e09d4f47a10f9e94b9d01b4afad5336dd57e6316.camel@collabora.com>
Subject: Re: [PATCH 1/3] media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report
 progress of capture
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>
Cc: mchehab@kernel.org, jai.luthra@linux.dev, detlev.casanova@collabora.com,
 	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com, 
	richard.leitner@linux.dev, jackson.lee@chipsnmedia.com, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	devarsht@ti.com, vigneshr@ti.com, srk@ti.com
Date: Tue, 01 Dec 2026 14:29:22 -0500
In-Reply-To: <265be1d1-317c-4831-b5c5-d59ffdd5630f@ti.com>
References: <20261129132825.4031308-1-s-vadapalli@ti.com>
	 <20261129132825.4031308-2-s-vadapalli@ti.com>
	 <a531bccd7b36304f150d3c25cfc6f4fa74f2ccd9.camel@collabora.com>
	 <265be1d1-317c-4831-b5c5-d59ffdd5630f@ti.com>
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
	protocol="application/pgp-signature"; boundary="=-vX25pJeH2EFUd/jqTLVc"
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

--=-vX25pJeH2EFUd/jqTLVc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Siddharth,

Le mardi 01 d=C3=A9cembre 2026 =C3=A0 10:56 +0530, Siddharth Vadapalli a =
=C3=A9crit=C2=A0:
> > device caches can spawn a worker that will signal the fence when the me=
mory is
> > actually ready. On top of which, you can deliver the fence once the tra=
nsfer is
> > proven to have started, rather then when its complet. Sub-frame, unless=
 you only
> > care about really slow devices, introduce very tight timing which only =
dma
> > fences will really cover.
> On platforms where sub-frames work without DMA Fences (Hardware-Managed=
=20
> Coherence or ARM64 pgprot_dmacoherent mapping), I assume that the latency=
=20
> advantage is noticeable (as documented in the cover-letter). The usage of=
=20
> DMA Fences will cover other platforms as well, but that would defeat the=
=20
> purpose of sub-frames due to higher latency. Hence, a limited support for=
=20
> sub-frames looks better despite not being supported on all platforms.
>=20
> Kindly let me know what you think regarding this and please correct me in=
=20
> case I have misunderstood your proposition for the usage of DMA Fences. I=
=20
> look forward to your feedback.

I really don't see your logic how DMA fence has **much higher latency**
then polling for a V4L2 event. But let's me describe from a video receiver
point of view what I had in mind:

- HW signals the start frame
- As needed, update the sub-frame signalling (e.g. if it changed)
- Emit one V4L2 event with an array of fences for each sync point

At this point, the buffer is empty, but userspace software can already
start programming the lower half of the ultra-low latency pipeline.

Software component would simply poll on the fence, like they would do for
the V4L2 event. With the benefit that each thread can have its own poll, so
you can wake directly in the thread doing the processing.

For hardware component, ideally they handle fences in the kernel. This is
true for all the GPU and NPU driver today, V4L2 is lagging behind. This
way, driver can go as far as using dma_fence_add_callback(), and trigger
the next block with the smallest possible latency really.

To continue the video reveiver:

- HW signal sync point 0 (irq), fence 0 is signalled
- ...
- HW signal sync point N, fence N is signalled

You cannot really achieve all this with just the V4L2 event alone. Remember
that this is how video games maximize their use of GPU hardware, its really
mean to achieve the best. Another aspect is that fences can be safely
shared accross process, where if you share you v4l2 device, you also give
control over it, its unsafe.

Nicolas

--=-vX25pJeH2EFUd/jqTLVc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaw8gEgAKCRDZQZRRKWBy
9OP9AQD0dMYY3Ve++zxTygl40OyeDAmYVPeRJ5uuzn5BzfjS6gD/X6M4sk+EbLg8
vcEIDtEHD4j5GcrrM9F7zkZ0KTykfQo=
=Mc0O
-----END PGP SIGNATURE-----

--=-vX25pJeH2EFUd/jqTLVc--
