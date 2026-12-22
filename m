Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.101.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946309;
	b=OonSDeEuket16pqWprnIL50mplfLb1euWk0J90MQLBs7epapATdWJ6Rsdsh1RiWWRYm4
	 kcpTaopE4Ls4QO8nd/CJETDQuIq0cJgVpdyRpw88btjxfR2lnlGX2TJ2EK7O/4o4YSzJ6
	 IT5OJsF4RIt2c+CAoYr3BWaxyEc1TbJKUmkBf6svr0uTQt3Thd1cboS8Pzqt+eiJkvliu
	 mST8RBX95uBvTFygxg6rKCr3cukFa1gElAZ72QB5cXenYNqcxyQA2zGMbrNaI1r0/Sz4m
	 kMf3ntLmAaoiN7h5iWlk8GabxUM+JqUtzNVt5WLY/ZbiJQXiaU/7lHMZYzK5O+zlr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946309;
	h=DMARC-Filter:Received:Received:X-Spam-Checker-Version:X-Spam-Level:
	 X-Spam-Status:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JsQlDdJjuhgVZKFXwnO28nR6+Jx9y0+XAOZXGWgHS0A=;
	b=5qenIr0XT5Lz9pdJkL9sQ+6sc0XfiNLcPq+khUQg0KtlRiFP1C5d873h4f0vM0bZddMU
	 D5uktmFc7vGqjZ9UPXLpSp4cIS4ObGLzfLZrnKS9yb/+/dLBMfVLUjjg3Y1Z+V+woysgC
	 LDAx7R1sTCxns1QUNzpcOD5+KuYfzIi2sJxikNkE4Jbx4eDQAIaOuJ+UJbjsh4sODMknv
	 LwwfTWHqtXNPfrOByl/mUpwO4RNgQN7P3iEW5Ao2jKRRh26z2SDrAFPQT9AKQ8lqrQOs5
	 s+R/rqFmBTCB6r2pgqehMs3r0zx9fS1nUJlIn+Dj8pyeHTYNKLIj8bz2oUaeiMe/lBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sys-base.io;
	spf=pass smtp.mailfrom=sys-base.io;
	arc=none smtp.remote-ip=185.233.101.22
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A38C606A333
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A38C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sys-base.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sys-base.io
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id 645B33700F76
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:31:38 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 3F48CB91E8F; Tue, 22 Dec 2026 13:31:36 +0000 (UTC)
X-Spam-Level: 
Received: from collins (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id EF1F2B91E87;
	Tue, 22 Dec 2026 13:31:34 +0000 (UTC)
Date: Tue, 22 Dec 2026 14:31:32 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: error27@gmail.com, gregkh@linuxfoundation.org, jernej.skrabec@gmail.com,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-sunxi@lists.linux.dev,
	mchehab@kernel.org, mripard@kernel.org, samuel@sholland.org,
	wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayp7tLLkgjOO_1Ai@collins>
References: <ayp0xSla3hptcnmS@stanley.mountain>
 <20261222132249.54344-1-lorenz.b.barta@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Mknn19NWDrFVbLWd"
Content-Disposition: inline
In-Reply-To: <20261222132249.54344-1-lorenz.b.barta@gmail.com>

--Mknn19NWDrFVbLWd
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

Le Tue 22 Dec 26, 14:22, Lorenz Barta a =C3=A9crit :
> On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> > On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > > Align multi-line function call arguments with the opening parenthesis=
 in
> > > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > > exceed 100 columns due to long V4L2 control macro names.
> >
> > So, you're just exchanging one checkpatch warning for another...  The
> > original was better.
>=20
> Hi Dan,
>=20
> Thanks for the review and the explanation. That makes sense =E2=80=94 I w=
ill
> drop this patch and avoid trading checkpatch warnings in the future.

Yes honestly this was done on purpose. The single-tab align is a lot
more readable than parenthesis align.

All the best,

Paul

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--Mknn19NWDrFVbLWd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsqe7QACgkQhP3B6o/u
lQzzTg/+N5BHRHfnwHfXlJMBekLaeM51zDxRqNuT+0aj0YkxPN2lkBhGgjQarWnj
TNClAdR6QPycBpr+5QuYWoy6OYXmZnngVxg5ToUoW5CzEpxnN7Pxx3vDgyxbwSt2
QEeXFkTz6H9CtIgREdZXtEwgxagdeD2TbRvdV78bZqeZZqyCNCfuOXlfGRbERWco
qabppNR+1relKLu0YdwYERDTXvJEp7FsvWvD/kc2MX+p1mvZt6qUX+Sk4jxdV2R0
dhB0sS43jqhQpCJVtkbT3968ZYJ2Pl1Vi7ekToaJ/iv/nG+O7DElPoYAV8VP4QW/
xMrdK2TFo2C+ljBMX95PUJQSpTp0oBWdPYWdtvncyiUqPPlfbvW8mmXkE07/S2dE
5Zq10EThDPbPTiV2H1fZduB8g7sRurVKs9qykJG0OKKuUmBC1Pb5xelEed1c9DZ0
ifS4EyGvLuEY3vMWyo/rDuKFgQusZdpRsdfGXB9SuCUkHjaIiiUH0rfX6ODnIH0a
uGNmd+sINLobnaN5W18163UctrA6wh4zRNyJpNXkp03Wi/4WqPx1wpoU61zGINuQ
IYSgI7ICI27RsSeeLwd81H3Zzo5quBDCuo6acS4Nb1C6dkAM5tOCkmu6YKG7C/qI
Vg7c9C5cKCRzHeuIYzPTdZ4cNNll7F9YgvPWoJ2RRjN/cfWdHfY=
=sm+a
-----END PGP SIGNATURE-----

--Mknn19NWDrFVbLWd--
