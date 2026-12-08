Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738313;
	b=YODKCRlcKe1SrGjst++WVSRzGZxyXLrrrz5ekgUE6DTk9H0n43ZvmWJR91LX6BuQaJIW
	 hCGLS7mkcU/GUXSh5rK9cXug0n5IXoCZQQF/ir/NM0LwvSjY2qz/omzp0BUAo60TDi3s8
	 XVRKVgdKAQSqmClV7uxu13A1dVsK2Ng269fWM9eyf00ohOxLKWKRoqG2Qn6N5ITv1nZ7o
	 RnfInLFWn0dk9jUoubXA3N98MDe+6Wgo3ThkkeCaiC9cZ2f22KIuUERQzNtAZ5HRyJvHM
	 a2w3H6Y2SW8ZV/E0f+nbbGCy1r3q40sb6/t1cbsWn8XSYjJUeKMZMfvws/TH2bYpLqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738313;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=I9dlXR9N7LWoT8ue1zA2/dUAkYZpPuzwCMX9M1A0t6c=;
	b=LSxqr2oR5OKnu8q9A+eZtlZQipDKWLoZesawhhavJ93tsnw4U+Y40CapPKVPglYXugIN
	 tTr0E4lw2rcSEWp8ybOvQlTPKhDxLXddVDYs+iC8taRouteHo7CH61yMKBSBrWYNb9jJ+
	 j+I605BQr+kqsaZ4Mhn+7/R/8IjvryyaJkfdFZnyQYONf8axIXmAEJp+RQxlMKC24iejS
	 FnvjwRgKYcUl6XCNFNWIJTBw+mZBM65RlPbEm3kGEKvBUONyuagtnhNtWeCn8MEVeMPEu
	 XCrZ6XA5YUH9mWJ713/nZJB1LR52C66Hv4WehcE582xAYFCid5yCm0lpcXkhkhtfTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GagBda1c;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7786606A339;
	Tue,  8 Dec 2026 13:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7786606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GagBda1c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796738305;
	bh=oO3wJuC9HIac7IcfL5rXJgx7k928d+trl68/PwP8Hqg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=GagBda1cbVNfaPKG3U9bwp/dtJv+FJ2pg4iaBcbcx0sUmXuJr3Pa5DRFwctf9AGFA
	 c4dTq9Ra1MPu8PgwH8coRe8lY2RVsWGVsZ+1rzpxy3YV0NE+my30JtbyfX9RqSUsEn
	 faU3s5ngF7GyZfkgnWU8bM1aFt4SZOTv8SFRM4rr1kJQ2+YbGOXyiaHh5xHzEwveB2
	 LQk/emSpzY7567s+P+cDvIZMNF4223sli1Uq8Wjxh670CEmj+aDcKvS4zDp6c+RfCg
	 Pc9jUHA0rfen1UtXXaDpgVWn+d4BluxM/So4BNi15AkRz5MIxe4WpiTfOl1ZFHjmQC
	 E1anR0VNt1G5A==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0A86117E05BD;
	Tue, 08 Dec 2026 14:58:23 +0100 (CET)
Message-ID: <94cf3d01cc17fa0f1c2012ea50bd0d4248a5b972.camel@collabora.com>
Subject: Re: [PATCH] media: chips-media: wave5: protect instances insertion
 with irq locks
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Nas Chung <nas.chung@chipsnmedia.com>, Yaohan Li
 <shunsheng1218@gmail.com>
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>, "linux-media@vger.kernel.org"	
 <linux-media@vger.kernel.org>, "linux-kernel@vger.kernel.org"	
 <linux-kernel@vger.kernel.org>, "jackson.lee"
 <jackson.lee@chipsnmedia.com>,  Mauro Carvalho Chehab	 <mchehab@kernel.org>
Date: Tue, 08 Dec 2026 08:58:22 -0500
In-Reply-To: <SL2P216MB2441D120AE8613E385B88266FB562@SL2P216MB2441.KORP216.PROD.OUTLOOK.COM>
References: <20261207070100.2593211-1-shunsheng1218@gmail.com>
	 <SL2P216MB2441D120AE8613E385B88266FB562@SL2P216MB2441.KORP216.PROD.OUTLOOK.COM>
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
	protocol="application/pgp-signature"; boundary="=-EW9Ga/wzaDzbRvZpTWV4"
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

--=-EW9Ga/wzaDzbRvZpTWV4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le mardi 08 d=C3=A9cembre 2026 =C3=A0 06:16 +0000, Nas Chung a =C3=A9crit=
=C2=A0:
> Hi, Yaohan.
>=20
> > -----Original Message-----
> > From: Yaohan Li <shunsheng1218@gmail.com>
> > Sent: Monday, December 7, 2026 4:01 PM
> > To: Nas Chung <nas.chung@chipsnmedia.com>; jackson.lee
> > <jackson.lee@chipsnmedia.com>; Mauro Carvalho Chehab <mchehab@kernel.or=
g>
> > Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>; Hans Verkuil
> > <hverkuil+cisco@kernel.org>; linux-media@vger.kernel.org; linux-
> > kernel@vger.kernel.org
> > Subject: [PATCH] media: chips-media: wave5: protect instances insertion
> > with irq locks
>=20
> ...
>=20
> > ---
> > Compile-tested with W=3D1 on x86_64 and arm64.  No physical Wave5 hardw=
are
> > is available; tested in x86_64 QEMU (KASAN + DEBUG_LIST + lockdep) with
> > wave5-vpu-{dec,enc}.c and wave5-helper.c against in-kernel
> > videodev/v4l2-mem2mem under concurrent /dev/video{0,1} open/close and
> > IRQ list walks (unpatched hits list_add corruption; patched passes with
> > zero warnings).  Scope is limited to open-path list locking.
> > Assisted by AI (Claude/Gemini); all code and testing reviewed by the au=
thor.
>=20
> Please use an Assisted-by: tag in the commit message, see
> Documentation/process/coding-assistants.rst.

Just fyi, Assistant-by: tag was dropped very recently, I'm simply removing
them from new MR, so no one has to make new revision just for that. Its
nice transparently to mention assistance in the uncommitted part of the
message.

Nicolas

>=20
> >=20
> > drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 8 +++++---
> > drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 8 +++++---
> > 2 files changed, 10 insertions(+), 6 deletions(-)
> >=20
> > diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
> > b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
> > index 180aac74884e3..274e96dd6a143 100644
> > --- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
> > +++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
> > @@ -1894,6 +1894,7 @@ static const struct v4l2_m2m_ops
> > wave5_vpu_dec_m2m_ops =3D {
> > static int wave5_vpu_open_dec(struct file *filp)
> > {
> > =09struct video_device *vdev =3D video_devdata(filp);
> > +=09unsigned long flags;
>=20
> Nit: move flags to the end of the declarations.
>=20
> > =09struct vpu_device *dev =3D video_drvdata(filp);
> > =09struct vpu_instance *inst =3D NULL;
> > =09struct v4l2_m2m_ctx *m2m_ctx;
> > @@ -1987,13 +1988,14 @@ static int wave5_vpu_open_dec(struct file *filp=
)
> > =09if (inst->dev->product_code !=3D WAVE515_CODE)
> > =09=09wave5_vdi_allocate_sram(inst->dev);
> >=20
> > -=09ret =3D mutex_lock_interruptible(&dev->dev_lock);
> > +=09ret =3D mutex_lock_interruptible(&dev->irq_lock);
> > =09if (ret)
> > =09=09goto cleanup_inst;
> >=20
> > +=09spin_lock_irqsave(&dev->irq_spinlock, flags);
> > =09list_add_tail(&inst->list, &dev->instances);
> > -
> > -=09mutex_unlock(&dev->dev_lock);
> > +=09spin_unlock_irqrestore(&dev->irq_spinlock, flags);
> > +=09mutex_unlock(&dev->irq_lock);
> >=20
> > =09return 0;
> >=20
> > diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
> > b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
> > index 34ec681feb166..108fa61f7c830 100644
> > --- a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
> > +++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
> > @@ -1586,6 +1586,7 @@ static const struct v4l2_m2m_ops
> > wave5_vpu_enc_m2m_ops =3D {
> > static int wave5_vpu_open_enc(struct file *filp)
> > {
> > =09struct video_device *vdev =3D video_devdata(filp);
> > +=09unsigned long flags;
>=20
> Same here.
>=20
> I reproduced the hang on TI J721S2 (Wave521C) with an open/close loop
> on the video nodes while decoding and encoding. The same test passes
> with this patch.
>=20
> Tested-by: Nas Chung <nas.chung@chipsnmedia.com>
>=20
> Thanks.
> Nas.

--=-EW9Ga/wzaDzbRvZpTWV4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxgM/gAKCRDZQZRRKWBy
9LmyAP9BkCnDaQUMfbNqeUEYFmriCanPcb4FCfe37fFbRn50mAEAse0stX1DhTZh
BNT8Gyfbtev6PMuAK0zZlHo24inQxA0=
=Nu6h
-----END PGP SIGNATURE-----

--=-EW9Ga/wzaDzbRvZpTWV4--
